# Tecnologías del Backend de SurtiTelas — Vista desde Flutter

## Tabla de contenidos

1. [Resumen ejecutivo](#resumen-ejecutivo)
2. [Tecnologías del Backend](#tecnologías-del-backend)
3. [API y protocolos desde Flutter](#api-y-protocolos-desde-flutter)
4. [Endpoints principales](#endpoints-principales)
5. [Autenticación desde Flutter](#autenticación-desde-flutter)
6. [Comunicación con el Backend](#comunicación-con-el-backend)
7. [Envío de archivos e imágenes](#envío-de-archivos-e-imágenes)
8. [Manejo de tokens](#manejo-de-tokens)
9. [Sincronización de datos](#sincronización-de-datos)
10. [Configuración desde Flutter](#configuración-desde-flutter)
11. [Estructura del Backend](#estructura-del-backend)
12. [Patrones del Backend](#patrones-del-backend)
13. [Buenas prácticas del Backend](#buenas-prácticas-del-backend)
14. [Problemas detectados](#problemas-detectados)
15. [Recomendaciones](#recomendaciones)
16. [Resumen](#resumen)
17. [Equivalencias WEB → FLUTTER para el Backend](#equivalencias-web--flutter-para-el-backend)

## Resumen ejecutivo

El backend de SurtiTelas permanece sin cambios. Está implementado en Node.js con TypeScript, Express, Prisma y PostgreSQL. Expone una API REST bajo `/api/v1` con autenticación JWT, control de acceso por roles, rate limiting, cache con Redis, logging con Winston, métricas con Prometheus y documentación OpenAPI/Swagger. Este documento describe exclusivamente cómo el cliente Flutter debe consumir este backend, manteniendo intacta toda la lógica del lado servidor.

## Tecnologías del Backend

- **Runtime**: Node.js con TypeScript 5.6.3
- **Framework**: Express 4.21.2
- **ORM**: Prisma 6.19.3
- **Base de datos**: PostgreSQL
- **Cache/Rate limit**: Redis 6.1.0
- **Autenticación**: JWT + bcrypt + Google OAuth
- **Validación**: Zod 3.23.8
- **Logging**: Winston 3.15.0
- **Documentación**: Swagger / OpenAPI 5.0.1 / 3.0.0
- **Testing**: Vitest 4.1.10 / Playwright 1.61.1

## API y protocolos desde Flutter

### REST

El backend expone múltiples rutas bajo `/api/v1`. Flutter consumirá estos endpoints mediante el cliente HTTP nativo `http` de Dart.

### Estructura de respuesta

El backend utiliza un envelope estándar:

```json
{
  "success": boolean,
  "data": any,
  "message": string,
  "error": string | null
}
```

Flutter debe parsear este envelope en todas las respuestas.

### Códigos de estado

- `200` — éxito
- `201` — creado
- `400` — error de validación
- `401` — no autenticado
- `403` — sin permisos
- `404` — recurso no encontrado
- `429` — rate limit excedido
- `500` — error interno

### CORS

El backend está configurado con CORS. Flutter debe incluir el header `Content-Type: application/json` y, cuando corresponda, `Authorization: Bearer <token>`.

## Endpoints principales

Todos los endpoints están bajo el prefijo `/api/v1`:

| Módulo | Endpoint base | Método |
|---|---|---|
| Autenticación | `/api/v1/auth` | POST |
| Catálogo | `/api/v1/catalog` | GET/POST |
| Clientes | `/api/v1/customers` | GET/POST/PUT/DELETE |
| Pedidos | `/api/v1/orders` | GET/POST/PUT |
| Stock/Inventario | `/api/v1/stock` | GET/POST/PUT |
| Producción | `/api/v1/production` | GET/POST/PUT |
| Notificaciones | `/api/v1/notifications` | GET |
| Pagos/Abonos | `/api/v1/payments` | GET/POST |
| Comprobantes | `/api/v1/receipts` | GET/POST |
| Reportes | `/api/v1/reports` | GET |
| Webhooks | `/api/v1/webhooks` | GET/POST |
| Health | `/health` | GET |
| Metrics | `/metrics` | GET |

### Endpoints específicos por rol

**Admin**: acceso completo a todos los endpoints.

**Asesor**: catálogo, pedidos, clientes (lectura), reportes de ventas.

**Bodeguero**: inventario/stock, producción, pedidos (lectura/actualización de estado).

**Repartidor**: domicilios/entregas, devoluciones, actualización de estado de pedidos.

**Cliente**: catálogo, pedidos propios, pagos/comprobantes propios.

## Autenticación desde Flutter

### Flujo actual en el backend

1. Login con credenciales → backend retorna access token y refresh token
2. Login con Google → backend valida con `google-auth-library`
3. Access token con TTL configurado por `ACCESS_TTL`
4. Refresh token con TTL configurado por `REFRESH_TTL`
5. Refresh automático vía cookie `httpOnly`

### Cómo debe consumirlo Flutter

1. **Login manual**: POST a `/api/v1/auth/login` con `email` y `password`
2. **Login con Google**: Flutter obtiene el token de Google Sign-In, lo envía al backend en `/api/v1/auth/google`
3. **Almacenamiento de tokens**: el access token se guarda en memoria; el refresh token debe guardarse en almacenamiento seguro
4. **Renovación automática**: antes de que expire el access token, Flutter debe llamar a `/api/v1/auth/refresh` con el refresh token
5. **Logout**: llamar a `/api/v1/auth/logout` e invalidar refresh token en backend

### Headers requeridos

```dart
{
  'Content-Type': 'application/json',
  'Authorization': 'Bearer <access_token>'
}
```

## Comunicación con el Backend

### Cliente HTTP actual en Flutter

```dart
// lib/data/datasources/user_remote_datasource.dart
final response = await client.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
```

### Cliente HTTP planificado

```dart
// Estructura planificada
class ApiClient {
  final http.Client client;
  final String baseUrl;
  
  Future<Map<String, dynamic>> get(String path, {Map<String, String>? headers}) async {
    final response = await client.get(
      Uri.parse('$baseUrl$path'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
        ...?headers,
      },
    );
    return _handleResponse(response);
  }
  
  Future<Map<String, dynamic>> post(String path, Map<String, dynamic> body) async {
    final response = await client.post(
      Uri.parse('$baseUrl$path'),
      headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $accessToken'},
      body: json.encode(body),
    );
    return _handleResponse(response);
  }
  
  Map<String, dynamic> _handleResponse(http.Response response) {
    final envelope = json.decode(response.body);
    if (envelope['success'] == true) {
      return envelope['data'];
    } else {
      throw Exception(envelope['error'] ?? envelope['message'] ?? 'Error desconocido');
    }
  }
}
```

## Envío de archivos e imágenes

### Backend

El backend maneja uploads en `/api/v1/catalog` y endpoints de evidencias mediante `multipart/form-data`.

### Flutter

Para enviar archivos desde Flutter:

```dart
// Ejemplo de envío de imagen
Future<void> uploadImage(String path) async {
  final request = http.MultipartRequest('POST', Uri.parse('$baseUrl/api/v1/upload'));
  request.files.add(await http.MultipartFile.fromPath('image', path));
  request.headers['Authorization'] = 'Bearer $accessToken';
  final response = await request.send();
  // manejar respuesta
}
```

Para enviar firmas digitales:

```dart
// signature -> bytes -> base64 -> enviar como JSON
final bytes = await _signatureController.toPngBytes();
final base64Image = base64Encode(bytes);
await apiClient.post('/api/v1/deliveries/$id/evidence', {
  'signature': base64Image,
  'photo': base64Photo,
});
```

## Manejo de tokens

### Access token

- Se envía en header `Authorization: Bearer <token>`
- Se almacena en memoria durante la sesión
- Se incluye en todas las requests a `/api/v1`

### Refresh token

- Se obtiene junto con el access token en login
- Se almacena en almacenamiento seguro (`flutter_secure_storage` planificado)
- Se envía a `/api/v1/auth/refresh` para obtener un nuevo access token
- Se invalida en logout

### Flujo de renovación

```dart
Future<Map<String, dynamic>> _authenticatedRequest(Future<http.Response> Function() request) async {
  Response response = await request();
  
  if (response.statusCode == 401) {
    await refreshAccessToken();
    response = await request();
  }
  
  return _handleResponse(response);
}
```

## Sincronización de datos

### Estrategia actual en Flutter

- Datos en memoria via `DataProvider`
- Sin sincronización automática con backend
- Operaciones CRUD locales que no persisten

### Estrategia planificada

- **Pull-to-refresh**: en listas principales
- **Cache local**: con `shared_preferences` o base de datos local para datos frecuentes
- **Sincronización por módulo**: cada BLoC maneja su propio ciclo de datos
- **Offline-first**: queue de operaciones pendientes para ejecutar cuando haya conexión

## Configuración desde Flutter

### Variables de entorno

No existe configuración por ambientes en el proyecto Flutter actual. Se planifica:

- `lib/config/env.dart` o `--dart-define` para inyectar `API_BASE_URL`
- Constantes de compilación para distinguir desarrollo, staging y producción

### Ejemplo con dart-define

```bash
flutter run --dart-define=API_BASE_URL=https://api.surtitelas.com
flutter run --dart-define=API_BASE_URL=http://localhost:3000
```

### Uso en código

```dart
const apiBaseUrl = String.fromEnvironment('API_BASE_URL', defaultValue: 'http://localhost:3000');
```

## Estructura del Backend

```text
software_SurtiTelas.Backend/
├── src/
│   ├── config/
│   │   ├── app.ts
│   │   ├── env.ts
│   │   ├── redis.ts
│   │   ├── swagger.ts
│   │   └── tracing.ts
│   ├── modules/
│   │   ├── auth/
│   │   ├── catalog/
│   │   ├── customers/
│   │   ├── orders/
│   │   ├── stock/
│   │   ├── production/
│   │   ├── notifications/
│   │   └── shared/
│   ├── shared/
│   │   ├── infrastructure/
│   │   ├── domain/
│   │   └── presentation/
│   └── server.ts
├── prisma/
│   └── schema.prisma
├── uploads/
├── docker-compose.yml
├── Dockerfile
└── package.json
```

## Patrones del Backend

- Arquitectura modular por dominio
- Repository pattern: `PrismaProductRepository`, `PrismaOrderRepository`
- Use cases / application services
- Middleware pipeline: autenticación, rate limiting, sanitización, cache, idempotency
- Event-driven architecture: event bus y suscriptores
- Dependency inversion: interfaces de repositorio y servicios concretos

## Buenas prácticas del Backend

- Separación clara entre dominio, aplicación e infraestructura
- Validación de entrada con Zod y middleware de Express
- Centralización de manejo de errores
- Uso de Redis para rate limiting y caché
- Observabilidad con logging, métricas y tracing
- Documentación OpenAPI integrada

## Problemas detectados

- No se detecta una configuración explícita de CSRF
- El backend usa `process.env` y validación de entorno, pero algunos archivos de ejemplo podrían requerir mayor documentación de valores sensibles
- La documentación de frontend es más extensa que la del backend en el repositorio

## Recomendaciones

1. Añadir tests de integración para módulos críticos como auth, catalog y orders
2. Considerar un flujo de CI/CD más formal con GitHub Actions o similar
3. Documentar mejor los contratos de API y los flujos de negocio por módulo
4. Evaluar el uso de una arquitectura más estricta de CQRS para módulos de lectura intensiva

## Resumen

| Categoría | Tecnología | Versión | Ubicación | Uso |
|---|---|---|---|---|
| Runtime | Node.js | No especificada | package.json | Ejecutar el backend |
| Framework | Express | 4.21.2 | package.json | Servidor HTTP |
| ORM | Prisma | 6.19.3 | prisma/schema.prisma | Acceso a PostgreSQL |
| Base de datos | PostgreSQL | No especificada | docker-compose.yml | Persistencia principal |
| Cache/Rate limit | Redis | 6.1.0 | src/config/redis.ts | Cache y rate limiting |
| Autenticación | JWT + bcrypt + Google OAuth | JWT 9.0.2 / bcryptjs 2.4.3 | src/modules/auth/... | Seguridad y sesiones |
| Validación | Zod | 3.23.8 | src/config/env.ts | Validación de esquemas |
| Logging | Winston | 3.15.0 | src/shared/infrastructure/logger.ts | Logging estructurado |
| Documentación | Swagger / OpenAPI | 5.0.1 / 3.0.0 | src/config/swagger.ts | Documentar endpoints |
| Testing | Vitest / Playwright | 4.1.10 / 1.61.1 | package.json | Pruebas unitarias y E2E |

## Equivalencias WEB → FLUTTER para el Backend

| Concepto WEB | Equivalente en FLUTTER (movilsurtitelas-main) |
|---|---|
| Axios / Fetch | http.Client de Dart |
| localStorage tokenStorage | Sin implementar (planificado: almacenamiento seguro) |
| Cookies httpOnly | Sin implementar (planificado: refresh token en secure storage) |
| React Router guards | Navigator imperativo sin guards centralizados |
| Context API auth | Provider + estado local en pantallas de login |
| React Query cache | Sin implementar (planificado: cache por BLoC) |
| Formik + Zod validations | Form nativo + Validators custom |
| Material UI components | Material Design 3 nativo |
| Recharts | fl_chart |
| React Leaflet | geolocator (solo ubicación, sin mapas visuales) |
| Sonner / toasts | SnackBar nativo |
| localStorage | Sin implementar (planificado: shared_preferences) |
