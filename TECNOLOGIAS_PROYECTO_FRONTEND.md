# Tecnologías del Frontend de SurtiTelas

## Tabla de contenidos

1. [Resumen ejecutivo](#resumen-ejecutivo)
2. [Tecnologías utilizadas](#tecnologías-utilizadas)
3. [Arquitectura de frontend](#arquitectura-de-frontend)
4. [UI y experiencia](#ui-y-experiencia)
5. [Estado y datos](#estado-y-datos)
6. [Routing y navegación](#routing-y-navegación)
7. [Autenticación y consumo de APIs](#autenticación-y-consumo-de-apis)
8. [Formularios y validaciones](#formularios-y-validaciones)
9. [Testing](#testing)
10. [Herramientas de desarrollo](#herramientas-de-desarrollo)
11. [Scripts](#scripts)
12. [Variables de entorno](#variables-de-entorno)
13. [Configuraciones importantes](#configuraciones-importantes)
14. [Estructura del proyecto](#estructura-del-proyecto)
15. [Patrones de diseño detectados](#patrones-de-diseño-detectados)
16. [Buenas prácticas detectadas](#buenas-prácticas-detectadas)
17. [Problemas encontrados](#problemas-encontrados)
18. [Recomendaciones de mejora](#recomendaciones-de-mejora)
19. [Resumen final](#resumen-final)

## Resumen ejecutivo

El frontend de SurtiTelas está construido con React 18, TypeScript y Vite. La aplicación implementa una interfaz de múltiples roles (admin, asesor, domiciliario, cliente) con rutas protegidas, un sistema de estado centralizado con Zustand, consumo de APIs REST a través de un cliente HTTP propio y una arquitectura por capas que separa presentación, aplicación, dominio e infraestructura.

## Tecnologías utilizadas

### Lenguajes

- TypeScript 5.2.2 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- JavaScript — usado en scripts auxiliares

### Frameworks y runtime

- React 18.2.0 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Vite 5.0.8 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json) y [software_SurtiTelas.Fronend/vite.config.ts](software_SurtiTelas.Fronend/vite.config.ts)

### Librerías UI y visuales

- Tailwind CSS 4.2.4 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Bootstrap 5.3.3 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Radix UI — múltiples componentes `@radix-ui/*`
- Framer Motion 12.40.0 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Lucide React 1.26.0 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Recharts 3.8.1 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- React Leaflet 4.2.1 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Sonner 2.0.7 — notificaciones
- React Hot Toast 2.6.0 — también presente como dependencia

### Gestión de estado

- Zustand 5.0.13 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Persistencia de sesión en [software_SurtiTelas.Fronend/src/core/stores/authStore.ts](software_SurtiTelas.Fronend/src/core/stores/authStore.ts)
- Store central para productos, clientes, pedidos y otros módulos en [software_SurtiTelas.Fronend/src/core/stores/index.ts](software_SurtiTelas.Fronend/src/core/stores/index.ts)

### Routing

- React Router DOM 7.15.1 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Rutas protegidas implementadas en [software_SurtiTelas.Fronend/src/presentation/routes/ProtectedRoute.tsx](software_SurtiTelas.Fronend/src/presentation/routes/ProtectedRoute.tsx)

### Formularios y validaciones

- React Hook Form 7.75.0 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- `@hookform/resolvers` 5.2.2 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Zod 4.4.3 — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)

### Autenticación

- Autenticación con backend mediante `authApi`
- Token storage en [software_SurtiTelas.Fronend/src/infrastructure/api/tokenStorage.ts](software_SurtiTelas.Fronend/src/infrastructure/api/tokenStorage.ts)
- Refresh automático de sesión en [software_SurtiTelas.Fronend/src/infrastructure/api/httpClient.ts](software_SurtiTelas.Fronend/src/infrastructure/api/httpClient.ts)
- Login con Google en [software_SurtiTelas.Fronend/src/presentation/pages/auth/LoginPage.tsx](software_SurtiTelas.Fronend/src/presentation/pages/auth/LoginPage.tsx)

### Consumo de APIs

- Cliente HTTP central en [software_SurtiTelas.Fronend/src/infrastructure/api/httpClient.ts](software_SurtiTelas.Fronend/src/infrastructure/api/httpClient.ts)
- Módulos de API separados: `authApi`, `catalogApi`, `customersApi`, `ordersApi`, etc.
- Integración con el backend bajo `/api/v1`

## Arquitectura de frontend

El frontend sigue una arquitectura por capas con una fuerte separación entre:

- `src/presentation` — páginas, rutas y componentes de interfaz
- `src/application` — casos de uso y lógica de aplicación
- `src/domain` — entidades y contratos de repositorios
- `src/infrastructure` — clientes HTTP, repositorios, adaptadores y mappers
- `src/shared` — componentes reutilizables, hooks, utilidades y estilos
- `src/core` — stores globales y tipos centrales

## UI y experiencia

La interfaz presenta una experiencia multi-rol con:

- páginas públicas para catálogo, carrito, contacto y sobre nosotros
- paneles administrativos
- paneles para asesor, cliente y domiciliario
- navegación con diseño basado en React Router y layouts por rol

Se detectan componentes de UI como:

- `Sidebar`
- `Layout`
- `ProtectedRoute`
- `Spinner`
- `ErrorBoundary`

## Estado y datos

- Zustand para estados globales y persistencia local
- Stores dedicados para autenticación, carrito y datos de negocio
- Hidración inicial desde el backend en [software_SurtiTelas.Fronend/src/app/providers/AppProviders.tsx](software_SurtiTelas.Fronend/src/app/providers/AppProviders.tsx)

## Routing y navegación

- `BrowserRouter` en [software_SurtiTelas.Fronend/src/presentation/pages/App.tsx](software_SurtiTelas.Fronend/src/presentation/pages/App.tsx)
- Rutas públicas y protegidas por rol
- Redirecciones desde rutas protegidas a login o `/unauthorized`

## Autenticación y consumo de APIs

- Inicio de sesión por credenciales y Google
- Almacena tokens en `localStorage` a través de `tokenStorage`
- Maneja refresh automático del access token vía cookie `httpOnly`
- Usa un envelope de respuesta estándar del backend: `{ success, data, message, error }`

## Formularios y validaciones

- Se detecta uso de React Hook Form y Zod para formularios y validación
- El flujo de login y registro usa componentes y lógica de autenticación con feedback por toasts

## Testing

### Frameworks

- Vitest — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Testing Library — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)

### Tipos de pruebas

- Pruebas unitarias y de componentes
- Pruebas de rutas protegidas
- Pruebas de páginas públicas y auth

## Herramientas de desarrollo

- ESLint — detectado en [software_SurtiTelas.Fronend/eslint.config.js](software_SurtiTelas.Fronend/eslint.config.js)
- Prettier — no se detecta configuración específica, aunque se usa en el backend
- TypeScript — detectado en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json)
- Vite — detectado en [software_SurtiTelas.Fronend/vite.config.ts](software_SurtiTelas.Fronend/vite.config.ts)
- Tailwind CSS — detectado
- Webpack / Babel / SWC — no se detectan en el frontend; Vite se encarga del bundling

## Scripts

Se encontraron los siguientes scripts en [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json):

```json
{
  "dev": "vite",
  "build": "tsc && vite build",
  "lint": "eslint . --report-unused-disable-directives --max-warnings=0",
  "preview": "vite preview",
  "start": "vite",
  "typecheck": "tsc --noEmit",
  "test": "vitest",
  "test:coverage": "vitest run --coverage"
}
```

## Variables de entorno

| Nombre | Archivo | Descripción |
|---|---|---|
| VITE_API_URL | [software_SurtiTelas.Fronend/.env.example](software_SurtiTelas.Fronend/.env.example) | URL base del backend para consumo de APIs |
| VITE_GOOGLE_CLIENT_ID | Detectado en el código | Client ID de Google OAuth |

## Configuraciones importantes

- [software_SurtiTelas.Fronend/vite.config.ts](software_SurtiTelas.Fronend/vite.config.ts) — configura aliases, proxy a `/uploads`, build y chunking
- [software_SurtiTelas.Fronend/tsconfig.json](software_SurtiTelas.Fronend/tsconfig.json) — configuración TS con aliases y paths
- [software_SurtiTelas.Fronend/eslint.config.js](software_SurtiTelas.Fronend/eslint.config.js) — reglas de linting para React y TypeScript
- [software_SurtiTelas.Fronend/tailwind.config.js](software_SurtiTelas.Fronend/tailwind.config.js) — configuración de Tailwind
- [software_SurtiTelas.Fronend/vitest.config.ts](software_SurtiTelas.Fronend/vitest.config.ts) — configuración de pruebas

## Estructura del proyecto

```text
software_SurtiTelas.Fronend/
├── src/
│   ├── app/
│   ├── core/
│   ├── domain/
│   ├── infrastructure/
│   ├── modules/
│   ├── presentation/
│   ├── services/
│   ├── shared/
│   └── tests/
├── public/
├── vite.config.ts
├── package.json
└── tsconfig.json
```

## Patrones de diseño detectados

- Arquitectura por capas (presentation/application/domain/infrastructure)
- Repository pattern para acceso a datos del backend
- Adapter pattern en los repositorios del frontend (`ApiProductRepository`, `ApiOrderRepository`)
- State store con Zustand
- Rutas protegidas por rol
- Mapper pattern para transformar DTOs del backend a entidades del frontend

## Buenas prácticas detectadas

- Uso de aliases de imports con `@`
- Separación clara entre UI y lógica de negocio
- Persistencia de sesiones de usuario
- Hidración de estado desde backend al montar la aplicación
- Componentes con carga diferida por rutas

## Problemas encontrados

- El README base es muy genérico y no refleja la arquitectura real del proyecto
- Hay múltiples módulos y páginas con lógica de negocio mezclada con la presentación
- Se detectan muchos archivos y rutas de auditoría/legacy, lo que puede dificultar la mantenibilidad

## Recomendaciones de mejora

- Consolidar una estrategia de diseño de componentes y patrones de layout más consistente
- Reducir la mezcla de lógica y presentación en algunas páginas de administración
- Añadir más pruebas de integración para flujo de autenticación y catálogo
- Revisar la carga de rutas y el chunking para mejorar rendimiento

## Resumen final

| Categoría | Tecnología | Versión | Ubicación | Uso |
|---|---|---|---|---|
| Framework | React | 18.2.0 | [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json) | Interfaz de usuario |
| Bundler | Vite | 5.0.8 | [software_SurtiTelas.Fronend/vite.config.ts](software_SurtiTelas.Fronend/vite.config.ts) | Desarrollo y build |
| Estado | Zustand | 5.0.13 | [software_SurtiTelas.Fronend/src/core/stores/authStore.ts](software_SurtiTelas.Fronend/src/core/stores/authStore.ts) | Estado global |
| Routing | React Router DOM | 7.15.1 | [software_SurtiTelas.Fronend/src/presentation/pages/App.tsx](software_SurtiTelas.Fronend/src/presentation/pages/App.tsx) | Navegación |
| UI | Tailwind CSS / Bootstrap / Radix UI | 4.2.4 / 5.3.3 | [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json) | Diseño y componentes |
| Formularios | React Hook Form + Zod | 7.75.0 / 4.4.3 | [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json) | Validación de formularios |
| Notificaciones | Sonner | 2.0.7 | [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json) | Feedback de usuario |
| Mapas | React Leaflet | 4.2.1 | [software_SurtiTelas.Fronend/src/presentation/pages/domiciliario/DeliveryMap.tsx](software_SurtiTelas.Fronend/src/presentation/pages/domiciliario/DeliveryMap.tsx) | Entregas |
| Gráficos | Recharts | 3.8.1 | [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json) | Dashboards |
| Testing | Vitest + Testing Library | 4.1.10 / 16.3.2 | [software_SurtiTelas.Fronend/package.json](software_SurtiTelas.Fronend/package.json) | Pruebas de UI |
