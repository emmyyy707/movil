# Tecnologías del Proyecto Móvil de SurtiTelas

## Tabla de contenidos

1. [Resumen ejecutivo](#resumen-ejecutivo)
2. [Tecnologías utilizadas](#tecnologías-utilizadas)
3. [Arquitectura](#arquitectura)
4. [Dependencias](#dependencias)
5. [Estructura de carpetas](#estructura-de-carpetas)
6. [Gestión de estado](#gestión-de-estado)
7. [Navegación](#navegación)
8. [Consumo de APIs](#consumo-de-apis)
9. [Autenticación](#autenticación)
10. [Base de datos local](#base-de-datos-local)
11. [Almacenamiento seguro](#almacenamiento-seguro)
12. [Manejo de imágenes](#manejo-de-imágenes)
13. [Configuración](#configuración)
14. [Flujo completo de la aplicación](#flujo-completo-de-la-aplicación)
15. [Comunicación con el Backend](#comunicación-con-el-backend)
16. [Patrones de diseño](#patrones-de-diseño)
17. [Buenas prácticas](#buenas-prácticas)
18. [Recomendaciones](#recomendaciones)
19. [Resumen](#resumen)
20. [Equivalencias WEB → FLUTTER](#equivalencias-web--flutter)

## Resumen ejecutivo

El proyecto móvil de SurtiTelas está construido con Flutter SDK 3.10.8 y Dart. La aplicación implementa una interfaz multi-rol (admin, asesor, bodeguero, repartidor, cliente) con pantallas dedicadas por rol, consumo de APIs REST a través del cliente HTTP nativo de Dart, y una arquitectura por capas inspirada en Clean Architecture. La gestión de estado combina BLoC para lógica de negocio y Provider/ChangeNotifier para estado global simple. Actualmente opera con datos mock y una fuente de datos remota de ejemplo.

## Tecnologías utilizadas

### Lenguajes

- Dart 3.10.8 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- Flutter — SDK principal

### Frameworks y runtime

- Flutter SDK ^3.10.8 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)

### Gestión de estado

- flutter_bloc ^8.1.3 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- provider ^6.1.1 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)

### Inyección de dependencias

- get_it ^7.6.4 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)

### Cliente HTTP

- http ^1.1.0 — detectado en [Movilsurtitelas-main/pubsec.yaml](Movilsurtitelas-main/pubspec.yaml)
- Implementado en [Movilsurtitelas-main/lib/data/datasources/user_remote_datasource.dart](Movilsurtitelas-main/lib/data/datasources/user_remote_datasource.dart)

### Autenticación

- google_sign_in ^6.1.0 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- Servicio implementado en [Movilsurtitelas-main/lib/core/google_sign_in_service.dart](Movilsurtitelas-main/lib/core/google_sign_in_service.dart)

### UI y componentes

- Material Design 3 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml) y [Movilsurtitelas-main/lib/main.dart](Movilsurtitelas-main/lib/main.dart)
- intl ^0.20.2 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- fl_chart ^1.2.0 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- share_plus ^12.0.2 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- url_launcher ^6.3.2 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)

### Features específicas móviles

- image_picker ^1.2.1 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- signature ^6.3.0 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- permission_handler ^12.0.1 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)
- geolocator ^14.0.2 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)

### Utilidades

- equatable ^2.0.5 — detectado en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml)

## Arquitectura

El proyecto móvil sigue una arquitectura por capas inspirada en Clean Architecture / DDD:

- `lib/core` — servicios transversales, inyección de dependencias, configuración
- `lib/data` — fuentes de datos, modelos de datos, repositorios implementados, datos mock
- `lib/domain` — entidades, contratos de repositorios, casos de uso
- `lib/models` — modelos de dominio adicionales
- `lib/presentation` — páginas, BLoCs, widgets de UI
- `lib/providers` — proveedores de estado global con ChangeNotifier
- `lib/utils` — formateadores, validadores, temas de color

Cada capa tiene una responsabilidad definida:

- **domain**: define entidades y contratos sin dependencias de frameworks
- **data**: implementa repositorios y fuentes de datos
- **presentation**: contiene la interfaz y la lógica de presentación
- **core**: servicios compartidos como Google Sign-In y contenedor de DI

## Dependencias

### production

- flutter
- flutter_localizations
- flutter_bloc
- get_it
- equatable
- http
- google_sign_in
- provider
- shared_preferences
- intl
- fl_chart
- share_plus
- url_launcher
- geolocator
- image_picker
- signature
- permission_handler

### dev_dependencies

- flutter_test
- flutter_lints

## Estructura de carpetas

```text
Movilsurtitelas-main/
├── Movilsurtitelas-main/
│   ├── lib/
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
│   │   │   │   ├── asesor/
│   │   │   │   ├── repartidor/
│   │   │   │   └── cliente/
│   │   │   └── widgets/
│   │   │       ├── surti_logo.dart
│   │   │       ├── user_list.dart
│   │   │       ├── cliente/
│   │   │   │   └── carrito_sheet.dart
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
│   └── ...
└── ...
```

## Gestión de estado

El proyecto utiliza una estrategia mixta de gestión de estado:

### BLoC (flutter_bloc)

- Implementado en [Movilsurtitelas-main/lib/presentation/blocs/user/](Movilsurtitelas-main/lib/presentation/blocs/user/)
- `UserBloc` maneja eventos y estados para la lógica de usuarios
- Estados: `UserInitial`, `UserLoading`, `UserLoaded`, `UserError`
- Registrado en el contenedor de DI como factory en [Movilsurtitelas-main/lib/core/injection_container.dart](Movilsurtitelas-main/lib/core/injection_container.dart)
- Consumido en [Movilsurtitelas-main/lib/presentation/pages/home_page.dart](Movilsurtitelas-main/lib/presentation/pages/home_page.dart)

### Provider / ChangeNotifier

- `DataProvider` en [Movilsurtitelas-main/lib/providers/data_provider.dart](Movilsurtitelas-main/lib/providers/data_provider.dart)
- Gestiona listas de clientes, productos, pedidos, abonos, producciones, domicilios y devoluciones
- Provee getters derivados para métricas de negocio (ventas del mes, clientes activos, stock bajo, etc.)
- Registrado como `ChangeNotifierProvider` en [Movilsurtitelas-main/lib/main.dart](Movilsurtitelas-main/lib/main.dart)

### Estado local

- `StatefulWidget` para pantallas con estado local (login, registro, catálogo, dashboards)
- Controladores de texto para formularios
- Estados locales para filtros, selección de categorías, visibilidad de contraseña, etc.

## Navegación

La navegación es imperativa utilizando el `Navigator` de Flutter:

- `Navigator.push` — para navegación estándar
- `Navigator.pushReplacement` — para reemplazar la pantalla actual
- `Navigator.pushNamed` — usado para rutas como `/register`
- `Navigator.pushNamedAndRemoveUntil` — usado para logout y limpieza de stack
- `Navigator.pop` — para retroceder o cerrar bottom sheets
- `MaterialPageRoute` — para transiciones estándar entre pantallas
- `showModalBottomSheet` — para menús emergentes y carrito de compras
- `Drawer` — menú lateral en catálogo de cliente

### Rutas por rol

- **Admin**: AdminDashboardScreen con bottom nav y modal bottom sheet para más opciones
- **Asesor**: AsesorDashboardScreen
- **Repartidor**: RepartidorDashboardScreen
- **Cliente**: CatalogoScreen con endDrawer para menú de cuenta

## Consumo de APIs

El cliente HTTP utilizado es el paquete nativo `http` de Dart:

- Cliente: `http.Client` registrado en GetIt en [Movilsurtitelas-main/lib/core/injection_container.dart](Movilsurtitelas-main/lib/core/injection_container.dart)
- Fuente de datos remota: [Movilsurtitelas-main/lib/data/datasources/user_remote_datasource.dart](Movilsurtitelas-main/lib/data/datasources/user_remote_datasource.dart)
- Actualmente consume una API de ejemplo externa (`jsonplaceholder.typicode.com`)
- No existe un cliente HTTP centralizado con interceptores, headers por defecto o manejo de refresh tokens

## Autenticación

- **Google Sign-In**: implementado en [Movilsurtitelas-main/lib/core/google_sign_in_service.dart](Movilsurtitelas-main/lib/core/google_sign_in_service.dart) usando `google_sign_in`
- **Login manual**: validación contra datos mock o búsqueda en datos locales
- No existe implementación de:
  - JWT
  - Refresh tokens
  - Almacenamiento de sesión persistente
  - Tokens en headers Authorization
  - Logout remoto

## Base de datos local

**No existe base de datos local en el proyecto.**

La aplicación actualmente opera con:
- Datos mock en memoria definidos en [Movilsurtitelas-main/lib/data/mock_data.dart](Movilsurtitelas-main/lib/data/mock_data.dart)
- Una fuente de datos remota de ejemplo para usuarios

No se detectan dependencias como:
- sqflite
- Hive
- Moor/Drift
- Isar
- ObjectBox

## Almacenamiento seguro

**No existe almacenamiento seguro implementado.**

La dependencia `shared_preferences` está declarada en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml) pero no se detecta uso en el código fuente actual.

No se detectan dependencias como:
- flutter_secure_storage
- local_auth
- biometry_storage

## Manejo de imágenes

- **Assets locales**: declarados en [Movilsurtitelas-main/pubspec.yaml](Movilsurtitelas-main/pubspec.yaml) bajo `assets/images/`
- **Imágenes remotas**: cargadas con `Image.network` en pantallas de catálogo
- **Cámara**: `image_picker` usado para tomar fotos en pantalla de completar entrega de repartidor en [Movilsurtitelas-main/lib/presentation/pages/repartidor/repartidor_completar_entrega_screen.dart](Movilsurtitelas-main/lib/presentation/pages/repartidor/repartidor_completar_entrega_screen.dart)
- **Firmas**: `signature` usado para captura de firma digital en entregas

## Configuración

**No existe sistema de configuración por ambientes.**

No se detectan:
- Archivos `.env` o variantes
- Flavors de Flutter
- Configuraciones separadas para desarrollo, staging o producción
- Variables de entorno inyectadas en tiempo de compilación

El proyecto usa un solo `pubspec.yaml` sin configuraciones adicionales de ambiente.

## Flujo completo de la aplicación

1. **Inicio**: `main.dart` inicializa la localización en español (`es_CO`) y lanza `SurticamisetasApp`
2. **Estado global**: `MultiProvider` envuelve la app con `DataProvider` y `ChangeNotifierProvider`
3. **Enrutamiento inicial**: Depende del estado de autenticación y rol del usuario:
   - No autenticado → `LoginPage`
   - Autenticado → Dashboard correspondiente al rol
4. **Login**:
   - Validación de formulario con `Form` y `TextFormField`
   - Login manual contra credenciales mock o búsqueda en datos locales
   - Opción de Google Sign-In
   - Callback `onLogin` que actualiza el estado de la app padre
5. **Registro**: `RegisterPage` con validaciones y navegación a `HomePage`
6. **Dashboards por rol**:
   - Admin: KPIs, acciones rápidas, alertas, pedidos recientes, bottom navigation
   - Asesor: catálogo, pedidos, perfil
   - Repartidor: entregas, tracking, devoluciones, perfil
   - Cliente: catálogo, carrito, checkout, mis pedidos
7. **Operaciones CRUD**:
   - Se realizan a través de `DataProvider` (estado local) o llamadas a BLoC
   - No hay persistencia real ni sincronización con backend activa

## Comunicación con el Backend

El backend de SurtiTelas es el mismo documentado en `TECNOLOGIAS_PROYECTO_BACKEND.md`. La aplicación móvil debe consumir sus endpoints bajo `/api/v1`.

**Estado actual de la comunicación:**

- **Cliente HTTP**: `http.Client` de Dart
- **Fuente remota**: Solo `UserRemoteDataSource` implementada, apuntando a `jsonplaceholder.typicode.com` (API de ejemplo)
- **Endpoints reales**: No implementados en el código actual
- **Mappers**: `UserModel` convierte entre JSON y entidad `User`
- **Repositorios**: `UserRepositoryImpl` implementa el contrato del dominio

**Lo que falta para conectarse al backend real:**

- Reemplazar la URL base por la del backend SurtiTelas
- Implementar los datasources remotos para clientes, productos, pedidos, abonos, domicilios, producciones y devoluciones
- Implementar manejo de JWT, refresh tokens y headers de autenticación
- Implementar manejo de errores HTTP y mensajes del envelope `{ success, data, message, error }`

## Patrones de diseño

- **Clean Architecture / DDD simplificado**: separación por capas domain, data, presentation
- **Repository pattern**: interfaces en domain, implementaciones en data
- **Use cases**: clases con método `call()` en `domain/usecases`
- **BLoC pattern**: eventos, estados y lógica de presentación separada
- **Service Locator**: `GetIt` para inyección de dependencias
- **Equatable**: para comparación de valor en entidades
- **Factory constructors**: para deserialización JSON en entidades
- **CopyWith**: para inmutabilidad y actualización de entidades
- **ChangeNotifier**: para estado global reactivo simple
- **StatefulWidget**: para estado local de pantallas

## Buenas prácticas

- Uso de enums para estados y tipos de dominio
- Entidades inmutables con `copyWith`
- Separación de responsabilidades por capas
- Uso de temas de color centralizados (`AppColorsTheme`)
- Formateo de moneda y fechas centralizado (`Formatters`)
- Validaciones separadas en clase `Validators`
- Componentes reutilizables (`CustomButton`, `CustomTextField`, `StatusBadge`)
- Manejo de temas claro/oscuro con Material 3
- Comentarios explicativos en servicios críticos

## Problemas encontrados

- No existe configuración de rutas nombradas en `MaterialApp`; sin embargo, el código usa `Navigator.pushNamed` en [login_page.dart:361](Movilsurtitelas-main/lib/presentation/pages/login_page.dart:361) y [catalogo_screen.dart:717](Movilsurtitelas-main/lib/presentation/pages/cliente/catalogo_screen.dart:717), lo cual causará errores en tiempo de ejecución.
- No hay persistencia local real; toda la aplicación depende de datos mock en memoria.
- No existe autenticación real con el backend; el login es simulado.
- `shared_preferences` está declarado pero no implementado.
- No hay manejo de errores estructurado para llamadas HTTP.
- No hay pruebas unitarias ni de widget implementadas.
- La navegación por roles se maneja en el widget raíz con condicionales, sin guards de ruta centralizados.

## Recomendaciones

1. **Definir rutas nombradas**: Agregar el mapa `routes` en `MaterialApp` o migrar a un paquete de navegación declarativa como `go_router`.
2. **Implementar persistencia local**: Usar `shared_preferences` o `flutter_secure_storage` para sesión y preferencias.
3. **Conectar al backend real**: Reemplazar `jsonplaceholder` por los endpoints reales de `/api/v1`.
4. **Implementar JWT**: Agregar manejo de access/refresh tokens y almacenamiento seguro.
5. **Completar BLoCs**: Actualmente solo existe `UserBloc`; se necesitan BLoCs para productos, pedidos, clientes, etc.
6. **Agregar pruebas**: Implementar pruebas unitarias para use cases y repositorios, y pruebas de widget para pantallas.
7. **Manejo de errores**: Implementar manejo estructurado de errores HTTP y mensajes al usuario.

## Resumen

| Categoría | Tecnología | Versión | Ubicación | Uso |
|---|---|---|---|---|
| Framework | Flutter | 3.10.8 | pubspec.yaml | Interfaz móvil |
| Estado | flutter_bloc + provider | 8.1.3 / 6.1.1 | lib/presentation/blocs, lib/providers | Gestión de estado |
| DI | get_it | 7.6.4 | lib/core/injection_container.dart | Inyección de dependencias |
| HTTP | http | 1.1.0 | lib/data/datasources | Cliente HTTP |
| Auth | google_sign_in | 6.1.0 | lib/core/google_sign_in_service.dart | Login con Google |
| UI | Material Design 3 | SDK | lib/main.dart | Componentes visuales |
| Utilidades | intl | 0.20.2 | lib/utils/formatters.dart | Formato de fechas y moneda |
| Gráficos | fl_chart | 1.2.0 | pubspec.yaml | Gráficos (no usado aún) |
| Testing | flutter_test + flutter_lints | SDK / 6.0.0 | pubspec.yaml | Pruebas y linting |
| Features | image_picker, signature, permission_handler, geolocator, share_plus, url_launcher | Varias | pubspec.yaml | Features móviles |

## Equivalencias WEB → FLUTTER

| Tecnología WEB | Tecnología MÓVIL (movilsurtitelas-main) | Notas |
|---|---|---|
| React | Flutter SDK | Widgets en lugar de componentes |
| TypeScript | Dart | Lenguaje tipado de Flutter |
| Vite | Flutter SDK / dart | Herramienta de build nativa |
| Zustand | flutter_bloc + provider | BLoC para lógica compleja, Provider para estado global simple |
| React Router DOM | Navigator (imperativo) | No hay router declarativo; no existe equivalencia a React Router en el proyecto actual |
| Axios | http (Dart) | Cliente HTTP nativo, no tiene interceptores configurados |
| React Hook Form | Form + TextFormField | Validación nativa de Flutter |
| Zod | Validators (custom) | Clase `Validators` en `lib/utils/validators.dart`; no hay Zod en Flutter |
| Material UI / Bootstrap / Tailwind / Radix UI | Material Design 3 | Widgets nativos de Flutter con tema personalizado |
| Tailwind CSS | No existe | No hay framework CSS en Flutter; estilos por código |
| Framer Motion | No existe | No hay librería de animaciones declarada; solo animaciones implícitas de Flutter |
| Lucide React | Icons (Flutter) | Iconos nativos de Flutter |
| Recharts | fl_chart | Librería declarada pero no usada en código actual |
| React Leaflet | geolocator | Solo para obtener ubicación; no hay mapas implementados |
| Sonner / React Hot Toast | SnackBar | Notificaciones nativas de Flutter |
| localStorage | No existe | No hay persistencia local implementada |
| Cookies httpOnly | No existe | No hay manejo de cookies ni refresh tokens |
| Context API | Provider / ChangeNotifier | `DataProvider` como estado global |
| React Query | No existe | No hay librería de fetching/cache declarada |
| Vitest | flutter_test | Framework de pruebas de Flutter |
| ESLint | flutter_lints | Linter de Dart/Flutter |
| Prettier | dart format | Formateador incluido en Dart SDK |
| Google OAuth | google_sign_in | Mismo proveedor, SDK diferente |
| Formik | Form + TextFormField | Formularios nativos con validación |
| JWT + bcrypt | No existe | No hay autenticación real implementada en Flutter |

### Diferencias detectadas entre versión Web y Flutter

1. **Router declarativo vs imperativo**
   - Web: React Router DOM con rutas protegidas por rol
   - Flutter: Navigator imperativo sin router centralizado
   - Razón: El proyecto móvil está en etapa inicial y no se ha implementado un router declarativo
   - Propuesta: Migrar a `go_router` para tener rutas tipadas, guards y deep linking

2. **Autenticación real vs mock**
   - Web: JWT, refresh tokens, cookies httpOnly, login con Google real
   - Flutter: Login simulado contra datos mock, Google Sign-In sin conexión al backend
   - Razón: El proyecto móvil es un prototipo/esqueleto sin conexión al backend real
   - Propuesta: Implementar `flutter_secure_storage`, JWT y conectar con los endpoints reales del backend

3. **Persistencia de sesión**
   - Web: localStorage + cookies para refresh automático
   - Flutter: No existe persistencia de sesión
   - Razón: No se ha implementado aún
   - Propuesta: Usar `shared_preferences` o `flutter_secure_storage` para tokens

4. **Estado global**
   - Web: Zustand para todo el estado global
   - Flutter: Mezcla de BLoC y Provider
   - Razón: El proyecto móvil usa `flutter_bloc` para lógica de negocio y `provider` para estado simple
   - Propuesta: Consistente mantener BLoC para eventos complejos y Provider para estado simple

5. **Testing**
   - Web: Vitest + Testing Library con pruebas implementadas
   - Flutter: Solo dependencias declaradas, sin pruebas implementadas
   - Razón: Proyecto móvil en etapa inicial
   - Propuesta: Agregar pruebas unitarias para use cases y pruebas de widget para pantallas

6. **Validación de formularios**
   - Web: React Hook Form + Zod
   - Flutter: Form nativo + clase Validators custom
   - Razón: Diferentes ecosistemas; Flutter no necesita librería externa para validación básica
   - Propuesta: Consistente; la validación nativa es suficiente para formularios móviles

7. **Cache y fetching**
   - Web: Posible uso de React Query o similar
   - Flutter: No existe librería de cache o fetching declarada
   - Razón: No implementado
   - Propuesta: Evaluar `dio` con interceptores para cache y manejo de tokens

8. **Mapas y tracking**
   - Web: React Leaflet para mapas
   - Flutter: `geolocator` declarado pero no implementado; no hay librería de mapas como `google_maps_flutter` o `flutter_map`
   - Razón: Feature planificada pero no desarrollada
   - Propuesta: Agregar `flutter_map` o `google_maps_flutter` si se requiere visualización de mapas

9. **Gráficos**
   - Web: Recharts
   - Flutter: `fl_chart` declarado pero no usado
   - Razón: Librería agregada en dependencias pero sin implementación
   - Propuesta: Usar `fl_chart` para dashboards cuando se conecte al backend

10. **Imágenes y media**
    - Web: Manejo de uploads con URLs
    - Flutter: `image_picker` y `signature` para features móviles específicas (foto de entrega, firma digital)
    - Razón: Features nativas del dispositivo móvil
    - Propuesta: Consistente; mantener `image_picker` para captura y `Image.network` para carga remota

### Forma de mantener consistencia entre ambas aplicaciones

1. **Compartir contratos de API**: Mantener el envelope de respuesta `{ success, data, message, error }` y los endpoints `/api/v1/...` iguales en ambos clientes.
2. **Modelos sincronizados**: Mantener los nombres de campos y tipos de datos iguales entre las entidades del backend, los modelos del frontend web y las entidades del dominio en Flutter.
3. **Roles y permisos**: Centralizar la lista de roles y permisos en el backend y consumirla desde ambos clientes.
4. **Variables de entorno**: Definir la URL base del backend como una constante/configurable en ambos proyectos.
5. **Navegación protegida**: Implementar guards de ruta por rol tanto en React Router como en el router de Flutter.
6. **CI/CD**: Usar pipelines separados pero con las mismas pruebas de contrato para garantizar compatibilidad.
7. **Documentación de API**: Mantener el OpenAPI del backend como fuente de verdad para ambos equipos.
