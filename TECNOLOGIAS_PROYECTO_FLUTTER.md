# Tecnologías del Proyecto Flutter de SurtiTelas

## Tabla de contenidos

1. [Resumen ejecutivo](#resumen-ejecutivo)
2. [Tecnologías utilizadas](#tecnologías-utilizadas)
3. [Arquitectura](#arquitectura)
4. [Dependencias](#dependencias)
5. [Estructura de carpetas](#estructura-de-carpetas)
6. [Modelos y DTOs](#modelos-y-dtos)
7. [Gestión de estado](#gestión-de-estado)
8. [Navegación](#navegación)
9. [Consumo de APIs](#consumo-de-apis)
10. [Autenticación](#autenticación)
11. [Base de datos local](#base-de-datos-local)
12. [Almacenamiento seguro](#almacenamiento-seguro)
13. [Manejo de imágenes](#manejo-de-imágenes)
14. [Permisos y features nativas](#permisos-y-features-nativas)
15. [Configuración](#configuración)
16. [Internacionalización](#internacionalización)
17. [Temas y estilos](#temas-y-estilos)
18. [Flujo completo de la aplicación](#flujo-completo-de-la-aplicación)
19. [Comunicación con el Backend](#comunicación-con-el-backend)
20. [Patrones de diseño](#patrones-de-diseño)
21. [Buenas prácticas](#buenas-prácticas)
22. [Problemas encontrados](#problemas-encontrados)
23. [Recomendaciones](#recomendaciones)
24. [Resumen](#resumen)
25. [Equivalencias WEB → FLUTTER](#equivalencias-web--flutter)

## Resumen ejecutivo

El proyecto móvil de SurtiTelas está construido con Flutter SDK 3.10.8 y Dart. Implementa una interfaz multi-rol (admin, asesor, bodeguero, repartidor, cliente) con pantallas dedicadas por rol, consumo de APIs REST a través del cliente HTTP nativo `http`, y una arquitectura por capas inspirada en Clean Architecture. La gestión de estado combina `flutter_bloc` para lógica de negocio y `provider`/`ChangeNotifier` para estado global simple. Actualmente opera con datos mock y una fuente de datos remota de ejemplo. El proyecto hereda directamente la estructura funcional del Frontend Web, manteniendo los mismos módulos, roles y flujos de negocio.

## Tecnologías utilizadas

### Lenguaje y runtime

- Dart 3.10.8 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- Flutter SDK ^3.10.8 — framework principal

### Gestión de estado

- flutter_bloc ^8.1.3 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- provider ^6.1.1 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)

### Inyección de dependencias

- get_it ^7.6.4 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)

### Cliente HTTP

- http ^1.1.0 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)

### Autenticación

- google_sign_in ^6.1.0 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)

### UI y diseño

- Material Design 3 — `useMaterial3: true` en [Movilsurtitelas-main/lib/main.dart](Movilsurtitelas-main/lib/main.dart)
- intl ^0.20.2 — formateo de fechas y moneda

### Features móviles

- image_picker ^1.2.1 — captura de fotos desde cámara
- signature ^6.3.0 — captura de firma digital
- permission_handler ^12.0.1 — manejo de permisos
- geolocator ^14.0.2 — obtención de ubicación
- share_plus ^12.0.2 — compartir contenido
- url_launcher ^6.3.2 — apertura de URLs externas

### Utilidades

- equatable ^2.0.5 — comparación de valor en entidades
- fl_chart ^1.2.0 — gráficos (usado en dashboards)
- shared_preferences ^2.2.2 — declarada pero no implementada

### Testing y linting

- flutter_test — SDK
- flutter_lints ^6.0.0 — reglas de linting

## Arquitectura

El proyecto sigue una arquitectura por capas inspirada en Clean Architecture / DDD:

- `lib/core` — servicios transversales, DI, configuración
- `lib/data` — fuentes de datos, modelos, repositorios, mock data
- `lib/domain` — entidades, contratos de repositorios, casos de uso
- `lib/models` — modelos de dominio adicionales
- `lib/presentation` — páginas, BLoCs, widgets
- `lib/providers` — estado global con ChangeNotifier
- `lib/utils` — formateadores, validadores, temas

### Capas y responsabilidades

**domain**: define entidades inmutables, contratos de repositorio y casos de uso sin dependencias de frameworks.

**data**: implementa repositorios, fuentes de datos remotas y modelos de mapeo JSON. Contiene datos mock para desarrollo.

**presentation**: contiene la interfaz de usuario, lógica de presentación con BLoC, y widgets reutilizables.

**core**: servicios compartidos como Google Sign-In, contenedor de DI con GetIt.

**providers**: `DataProvider` como fuente de verdad global para datos de negocio en memoria.

## Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  flutter_bloc: ^8.1.3
  get_it: ^7.6.4
  equatable: ^2.0.5
  http: ^1.1.0
  google_sign_in: ^6.1.0
  provider: ^6.1.1
  shared_preferences: ^2.2.2
  intl: ^0.20.2
  fl_chart: ^1.2.0
  share_plus: ^12.0.2
  url_launcher: ^6.3.2
  geolocator: ^14.0.2
  image_picker: ^1.2.1
  signature: ^6.3.0
  permission_handler: ^12.0.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

## Estructura de carpetas

```text
Movilsurtitelas-main/
├── Movilsurtitelas-main/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── core/
│   │   │   ├── google_sign_in_service.dart
│   │   │   └── injection_container.dart
│   │   ├── data/
│   │   │   ├── mock_data.dart
│   │   │   ├── datasources/
│   │   │   │   └── user_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── user_model.dart
│   │   │   └── repositories/
│   │   │       └── user_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── user.dart
│   │   │   │   ├── cliente.dart
│   │   │   │   ├── producto.dart
│   │   │   │   ├── pedido.dart
│   │   │   │   ├── abono.dart
│   │   │   │   ├── domicilio.dart
│   │   │   │   ├── produccion.dart
│   │   │   │   └── devolucion.dart
│   │   │   ├── repositories/
│   │   │   │   └── user_repository.dart
│   │   │   └── usecases/
│   │   │       └── get_users.dart
│   │   ├── models/
│   │   │   ├── user.dart
│   │   │   ├── cliente.dart
│   │   │   ├── producto.dart
│   │   │   ├── pedido.dart
│   │   │   ├── abono.dart
│   │   │   ├── domicilio.dart
│   │   │   ├── produccion.dart
│   │   │   └── devolucion.dart
│   │   ├── presentation/
│   │   │   ├── blocs/
│   │   │   │   └── user/
│   │   │   │       ├── user_bloc.dart
│   │   │   │       ├── user_event.dart
│   │   │   │       └── user_state.dart
│   │   │   ├── pages/
│   │   │   │   ├── login_page.dart
│   │   │   │   ├── register_page.dart
│   │   │   │   ├── home_page.dart
│   │   │   │   ├── admin/
│   │   │   │   │   ├── admin_dashboard_screen.dart
│   │   │   │   │   ├── abonos_screen.dart
│   │   │   │   │   ├── clientes_screen.dart
│   │   │   │   │   ├── devoluciones_screen.dart
│   │   │   │   │   ├── domicilios_screen.dart
│   │   │   │   │   ├── inventario_screen.dart
│   │   │   │   │   ├── pedidos_screen.dart
│   │   │   │   │   ├── produccion_screen.dart
│   │   │   │   │   └── productos_screen.dart
│   │   │   │   ├── asesor/
│   │   │   │   │   ├── asesor_catalogo_screen.dart
│   │   │   │   │   ├── asesor_dashboard_screen.dart
│   │   │   │   │   ├── asesor_pedidos_screen.dart
│   │   │   │   │   └── asesor_perfil_screen.dart
│   │   │   │   ├── cliente/
│   │   │   │   │   ├── catalogo_screen.dart
│   │   │   │   │   ├── checkout_screen.dart
│   │   │   │   │   ├── mis_pedidos_screen.dart
│   │   │   │   │   └── producto_detalle_screen.dart
│   │   │   │   └── repartidor/
│   │   │   │       ├── devoluciones_screen.dart
│   │   │   │       ├── entregas_completadas_screen.dart
│   │   │   │       ├── rastreo_entrega_screen.dart
│   │   │   │       ├── repartidor_completar_entrega_screen.dart
│   │   │   │       ├── repartidor_dashboard_screen.dart
│   │   │   │       ├── repartidor_entregas_pendientes_screen.dart
│   │   │   │       └── repartidor_perfil_screen.dart
│   │   │   └── widgets/
│   │   │       ├── surti_logo.dart
│   │   │       ├── user_list.dart
│   │   │       ├── cliente/
│   │   │       │   └── carrito_sheet.dart
│   │   │       └── common/
│   │   │           └── custom_components.dart
│   │   ├── providers/
│   │   │   └── data_provider.dart
│   │   ├── utils/
│   │   │   ├── app_colors.dart
│   │   │   ├── formatters.dart
│   │   │   └── validators.dart
│   │   └── main.dart
│   ├── assets/
│   │   └── images/
│   ├── pubspec.yaml
│   └── test/ (no existe actualmente)
```

## Modelos y DTOs

### Entidades de dominio (lib/domain/entities/)

Todas las entidades son inmutables, extenden `Equatable` y poseen `fromJson`, `toJson` y `copyWith`:

- `User` — roles: admin, asesor, bodeguero, repartidor, cliente
- `Cliente` — tipoCliente: mayorista/minorista
- `Producto` — categoría, stock, stockPorTalla, estado
- `Pedido` — con items, total, abonado, saldo, estado
- `ItemPedido` — detalle de línea de pedido
- `Abono` — método de pago: efectivo, transferencia, tarjeta
- `Domicilio` — estados: pendiente, enCamino, entregado, fallido
- `ProcesoProduccion` — etapas: corte, confeccion, estampado
- `Devolucion` — con productos devueltos y estados
- `ProductoDevolucion` — detalle de devolución

### Modelos de datos (lib/data/models/)

- `UserModel` — extiende `User`, implementa `fromJson`, `toJson` y `fromEntity` para mapeo entre API y dominio

No existen DTOs separados; las entidades de dominio cumplen la función de DTOs de transporte.

## Gestión de estado

### BLoC (flutter_bloc)

- `UserBloc` en [lib/presentation/blocs/user/](lib/presentation/blocs/user/)
- Eventos: `GetUsersEvent`
- Estados: `UserInitial`, `UserLoading`, `UserLoaded`, `UserError`
- Registrado como factory en GetIt
- Consumido vía `BlocBuilder` y `context.read`

### Provider / ChangeNotifier

- `DataProvider` en [lib/providers/data_provider.dart](lib/providers/data_provider.dart)
- Gestiona listas completas de negocio: clientes, productos, pedidos, abonos, producciones, domicilios, devoluciones
- Expone getters derivados: `ventasDelMes`, `ventasHoy`, `clientesActivos`, `pedidosEnProduccion`, `saldoPendiente`, `productosStockBajo`, `domiciliosPendientes`, `pedidosRecientes`
- Registrado como `ChangeNotifierProvider` en `MultiProvider`
- Consumido vía `Consumer<DataProvider>` o `context.read<DataProvider>()`

### Estado local

- `StatefulWidget` para pantallas con filtros, búsquedas, selección de categorías, visibilidad de contraseña
- `Form` + `TextFormField` con validadores locales
- Controladores de texto para entradas de usuario

## Navegación

La navegación es **imperativa** usando el `Navigator` de Flutter:

- `Navigator.push(context, MaterialPageRoute(...))` — navegación estándar
- `Navigator.pushReplacement` — reemplaza pantalla actual
- `Navigator.pushNamed` — usado para `/register` y `/login`
- `Navigator.pushNamedAndRemoveUntil` — logout con limpieza de stack
- `Navigator.pop` — retroceder o cerrar modales
- `showModalBottomSheet` — menús, carrito, formularios emergentes
- `Drawer` / `endDrawer` — menús laterales

### Navegación por rol

- **Admin**: Bottom navigation + modal bottom sheet para más opciones
- **Asesor**: Bottom navigation con Inicio, Pedidos, Catálogo, Perfil
- **Repartidor**: Bottom navigation con Inicio, Entregas, Completadas, Perfil
- **Cliente**: endDrawer para Mi Cuenta y Mis Pedidos

## Consumo de APIs

### Cliente HTTP

- Cliente nativo `http` de Dart
- Registrado como lazy singleton en GetIt en [lib/core/injection_container.dart](lib/core/injection_container.dart)
- Fuente de datos remota: [lib/data/datasources/user_remote_datasource.dart](lib/data/datasources/user_remote_datasource.dart)

### Estado actual

- Solo `UserRemoteDataSource` implementada
- Apunta a `https://jsonplaceholder.typicode.com/users` (API de ejemplo)
- No existe cliente HTTP centralizado con interceptores, headers por defecto o manejo de refresh tokens
- No hay manejo estructurado de errores HTTP ni mappers para otros módulos

### Lo planificado para el backend real

- Reemplazar URL base por `/api/v1` del backend SurtiTelas
- Implementar datasources para clientes, productos, pedidos, abonos, domicilios, producciones, devoluciones
- Agregar headers `Authorization: Bearer <token>`
- Manejar envelope de respuesta `{ success, data, message, error }`

## Autenticación

### Google Sign-In

- Servicio: [lib/core/google_sign_in_service.dart](lib/core/google_sign_in_service.dart)
- Scopes: `email`, `profile`
- Usado en LoginPage y RegisterPage

### Login manual

- Validación contra datos mock o búsqueda en `MockData.users`
- Credenciales de prueba: `admin@surtitelas.com` / `123456`
- Callback `onLogin` que actualiza el estado de la app padre

### Estado actual

- No hay JWT
- No hay refresh tokens
- No hay almacenamiento de sesión persistente
- No hay logout remoto
- No hay validación de tokens en requests HTTP

## Base de datos local

**No existe base de datos local.**

La aplicación opera con:
- Datos mock en memoria en [lib/data/mock_data.dart](lib/data/mock_data.dart)
- `DataProvider` como fuente de verdad en memoria

No se detectan dependencias como sqflite, Hive, Drift, Isar u ObjectBox.

## Almacenamiento seguro

**No existe almacenamiento seguro implementado.**

`shared_preferences` está declarada en pubspec.yaml pero no se usa en el código fuente actual.

No se detectan dependencias como flutter_secure_storage, local_auth o biometry_storage.

## Manejo de imágenes

- **Assets locales**: declarados en `assets/images/` en pubspec.yaml
- **Imágenes remotas**: `Image.network` en catálogo con `errorBuilder`
- **Cámara**: `image_picker` usado en `RepartidorCompletarEntregaScreen`
- **Firma digital**: `signature` usado en pantalla de entrega de repartidor
- **Placeholders**: íconos locales cuando no hay imagen disponible

## Permisos y features nativas

- `permission_handler` declarado para manejo de permisos
- `geolocator` declarado para obtener ubicación del repartidor
- `image_picker` requiere permisos de cámara/galería
- `signature` para captura de firma en pantalla táctil

## Configuración

**No existe sistema de configuración por ambientes.**

No se detectan:
- Archivos `.env`
- Flavors de Flutter
- Configuraciones separadas desarrollo/staging/producción
- Variables de entorno inyectadas en build

Solo existe un `pubspec.yaml` sin configuraciones adicionales.

## Internacionalización

- `intl` usado para formateo de fechas y moneda
- `flutter_localizations` declarado en pubspec.yaml
- Inicialización de formato de fechas en español (`es_CO`) en main.dart
- No existen archivos `.arb` ni sistema de traducciones multi-idioma

## Temas y estilos

- `AppColorsTheme` con implementaciones `AppColorsLight` y `AppColorsDark` en [lib/utils/app_colors.dart](lib/utils/app_colors.dart)
- Tema Material 3 con `useMaterial3: true`
- Modo claro/oscuro controlado por `_isDarkMode` en el widget raíz
- Colores semánticos: success, error, warning, info con variantes de fondo
- Componentes reutilizables: `CustomButton`, `CustomTextField`, `StatusBadge`

## Flujo completo de la aplicación

1. **Inicio**: `main()` inicializa localización `es_CO` y lanza `SurticamisetasApp`
2. **Inyección de dependencias**: `MultiProvider` envuelve la app con `DataProvider`
3. **Enrutamiento inicial**: depende de estado de autenticación y rol:
   - No autenticado → `LoginPage`
   - Admin → `AdminDashboardScreen`
   - Asesor → `AsesorDashboardScreen`
   - Repartidor → `RepartidorDashboardScreen`
   - Cliente → `CatalogoScreen`
4. **Login**:
   - Validación con `Form` y `TextFormField`
   - Login manual contra credenciales mock
   - Opción Google Sign-In
   - Callback `onLogin` actualiza estado de app padre
5. **Registro**: `RegisterPage` con validaciones y navegación a `HomePage`
6. **Dashboards**:
   - Admin: KPIs, acciones rápidas, alertas, pedidos recientes, bottom nav
   - Asesor: métricas, gráfico de ventas, accesos rápidos, actividad reciente
   - Repartidor: estado del día, métricas, gráfico de entregas, entregas de hoy
   - Cliente: catálogo, búsqueda, filtros, carrito, checkout
7. **Operaciones CRUD**:
   - Admin: crear/ver clientes, productos, pedidos, abonos, domicilios, producciones, devoluciones
   - Asesor: crear pedidos, ver catálogo
   - Repartidor: ver entregas, completar entregas con foto y firma
   - Cliente: ver catálogo, agregar al carrito, checkout, ver mis pedidos
8. **Cierre de sesión**: retorno a LoginPage con limpieza de stack

## Comunicación con el Backend

El backend es el mismo documentado en `TECNOLOGIAS_PROYECTO_BACKEND.md`. La app móvil consumirá sus endpoints bajo `/api/v1`.

### Estado actual

- Cliente HTTP: `http.Client`
- Fuente remota: solo `UserRemoteDataSource` apuntando a `jsonplaceholder.typicode.com`
- No hay tokens, no hay headers de autenticación, no hay manejo de errores estructurado

### Estado planificado

- Cliente HTTP centralizado con interceptores para agregar `Authorization: Bearer <access_token>`
- Manejo de JWT: access token en memoria, refresh token en almacenamiento seguro
- Envelope de respuesta: `{ success, data, message, error }`
- Mappers por módulo: UserModel, ProductoModel, PedidoModel, etc.
- Repositorios por módulo implementando contratos del dominio
- Manejo de errores con excepciones custom y mensajes al usuario

## Patrones de diseño

- **Clean Architecture / DDD simplificado**: separación por capas domain, data, presentation
- **Repository pattern**: interfaces en domain, implementaciones en data
- **Use cases**: clases con método `call()` en domain/usecases
- **BLoC pattern**: eventos, estados, lógica de presentación separada
- **Service Locator**: GetIt para inyección de dependencias
- **Equatable**: comparación de valor en entidades
- **Factory constructors**: deserialización JSON
- **CopyWith**: inmutabilidad y actualización de entidades
- **ChangeNotifier**: estado global reactivo simple
- **StatefulWidget**: estado local de pantallas
- **Material 3 Design System**: componentes visuales nativos

## Buenas prácticas

- Entidades inmutables con `copyWith`
- Separación de responsabilidades por capas
- Uso de enums para estados y tipos de dominio
- Tema de colores centralizado con variantes claro/oscuro
- Formateo centralizado de moneda y fechas
- Validaciones separadas en clase `Validators`
- Componentes reutilizables en widgets comunes
- Manejo de temas claro/oscuro consistente
- Nombres de archivos en snake_case
- Imports organizados por capa

## Problemas encontrados

1. **Rutas nombradas sin definir**: `Navigator.pushNamed(context, '/register')` y `Navigator.pushNamedAndRemoveUntil('/login', ...)` se usan pero `MaterialApp` no tiene propiedad `routes` ni `initialRoute` ni `onGenerateRoute`. **Esto causará crash en runtime.**
2. **GetIt no inicializado**: `main.dart` no llama a `init()` del contenedor de dependencias, por lo que `sl` no registrará BLoCs ni repositorios.
3. **BLoC no provisto**: `UserBloc` está registrado en GetIt pero no se provee en el widget tree mediante `BlocProvider`, por lo que `BlocBuilder` y `context.read<UserBloc>()` fallarán.
4. **shared_preferences declarada pero no usada**: No hay implementación de persistencia.
5. **Datos mock como fuente de verdad**: No hay conexión real con el backend; toda la app depende de `MockData`.
6. **Login simulado**: No hay validación real contra API, ni JWT, ni refresh tokens.
7. **Falta manejo de errores HTTP**: `UserRemoteDataSource` lanza `Exception` genérica sin diferenciar códigos de estado.
8. **geolocator importado pero no usado**: En `repartidor_dashboard_screen.dart` se importa pero no se utiliza en el código actual.

## Recomendaciones

1. **Definir rutas nombradas**: Agregar mapa `routes` en `MaterialApp` o migrar a `go_router` para routing declarativo con guards.
2. **Inicializar GetIt en main**: Llamar `await init()` antes de `runApp()` y envolver la app con `MultiBlocProvider`.
3. **Implementar persistencia**: Usar `shared_preferences` o `flutter_secure_storage` para sesión y preferencias.
4. **Conectar al backend real**: Reemplazar `jsonplaceholder` por endpoints `/api/v1` del backend SurtiTelas.
5. **Implementar JWT**: Agregar manejo de access/refresh tokens, almacenamiento seguro y renovación automática.
6. **Completar BLoCs**: Crear `ProductoBloc`, `PedidoBloc`, `ClienteBloc`, etc., para cada módulo de negocio.
7. **Agregar pruebas**: Implementar pruebas unitarias para use cases y repositorios, y pruebas de widget para pantallas.
8. **Manejo de errores**: Implementar excepciones custom y mensajes de error consistentes.

## Resumen

| Categoría | Tecnología | Versión | Ubicación | Uso |
|---|---|---|---|---|
| Framework | Flutter SDK | 3.10.8 | pubspec.yaml | Interfaz móvil |
| Estado | flutter_bloc + provider | 8.1.3 / 6.1.1 | lib/presentation/blocs, lib/providers | Gestión de estado |
| DI | get_it | 7.6.4 | lib/core/injection_container.dart | Inyección de dependencias |
| HTTP | http | 1.1.0 | lib/data/datasources | Cliente HTTP |
| Auth | google_sign_in | 6.1.0 | lib/core/google_sign_in_service.dart | Login con Google |
| UI | Material Design 3 | SDK | lib/main.dart | Componentes visuales |
| Gráficos | fl_chart | 1.2.0 | lib/presentation/pages/asesor | Dashboards |
| Formato | intl | 0.20.2 | lib/utils/formatters.dart | Fechas y moneda |
| Features | image_picker, signature, permission_handler, geolocator, share_plus, url_launcher | Varias | pubspec.yaml | Features móviles |
| Utilidades | equatable | 2.0.5 | lib/domain/entities | Comparación de valor |
| Testing | flutter_test + flutter_lints | SDK / 6.0.0 | pubspec.yaml | Pruebas y linting |

## Equivalencias WEB → FLUTTER

| Tecnología WEB | Tecnología FLUTTER (movilsurtitelas-main) | Notas |
|---|---|---|
| React 18 | Flutter SDK 3.10.8 | Widgets en lugar de componentes JSX |
| TypeScript | Dart 3.10.8 | Lenguaje tipado con null safety |
| Vite | Flutter SDK / dart | Herramienta de build nativa |
| Zustand | flutter_bloc + provider | BLoC para lógica compleja, Provider para estado global simple |
| React Router DOM | Navigator (imperativo) | Sin router declarativo; navegación por Navigator.push |
| Axios | http (Dart) | Cliente HTTP nativo sin interceptores |
| React Hook Form | Form + TextFormField | Formularios nativos con validación |
| Zod | Validators (custom) | Clase `Validators` en lib/utils/validators.dart |
| Material UI / Bootstrap / Tailwind / Radix UI | Material Design 3 | Widgets nativos con tema personalizado |
| Tailwind CSS | No existe | Sin framework CSS; estilos por código |
| Framer Motion | No existe | Sin librería de animaciones declarada |
| Lucide React | Icons (Flutter) | Iconos nativos de Flutter |
| Recharts | fl_chart | Librería declarada y usada en dashboards |
| React Leaflet | geolocator | Solo obtención de ubicación; no hay mapas visuales |
| Sonner / React Hot Toast | SnackBar | Notificaciones nativas de Flutter |
| localStorage | No existe | Sin persistencia local implementada |
| Cookies httpOnly | No existe | Sin manejo de cookies ni refresh tokens |
| Context API | Provider / ChangeNotifier | `DataProvider` como estado global |
| React Query | No existe | Sin librería de fetching/cache |
| Vitest | flutter_test | Framework de pruebas de Flutter |
| ESLint | flutter_lints | Linter de Dart/Flutter |
| Prettier | dart format | Formateador incluido en Dart SDK |
| Google OAuth | google_sign_in | Mismo proveedor, SDK nativo de Flutter |
| Formik | Form + TextFormField | Formularios nativos |
| JWT + bcrypt | No existe | Sin autenticación real implementada aún |
| localStorage tokenStorage | No existe | Sin almacenamiento de sesión |
| Tailwind config | AppColorsTheme | Tema centralizado en lib/utils/app_colors.dart |
