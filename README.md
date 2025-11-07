# Football Fixtures App ⚽

Una aplicación Flutter profesional que permite gestionar fixtures de fútbol y guardarlos como favoritos con nombres personalizados. Implementa Clean Architecture, BLoC/Cubit, y persistencia local con Hive.

## 📱 Screenshots

<div align="center">
  <img src="assets/one.png" alt="Fixtures List - Pantalla Principal" width="250" style="margin: 10px"/>
  <img src="assets/two.png" alt="Create Favorite - Crear Favorito" width="250" style="margin: 10px"/>
  <img src="assets/three.png" alt="Favorites List - Lista de Favoritos" width="250" style="margin: 10px"/>
</div>

<p align="center">
  <em>Izquierda: Lista de Fixtures con búsqueda | Centro: Crear Favorito | Derecha: Lista de Favoritos</em>
</p>

## 📋 Descripción

Esta aplicación demuestra la implementación de **Clean Architecture con Vertical Slicing**, utilizando **BLoC/Cubit** para la gestión de estado y **Hive** para persistencia local. Desarrollada siguiendo las mejores prácticas de Flutter y cumpliendo todos los requisitos de la prueba técnica.

## ✨ Características Principales

- ✅ **Listar fixtures** de partidos de fútbol desde JSON local (API simulada)
- ✅ **Búsqueda en tiempo real** por equipo, liga o estadio
- ✅ **Guardar favoritos** con nombres personalizados
- ✅ **CRUD completo** de favoritos (Create, Read, Update, Delete)
- ✅ **Detalle completo** de cada fixture/favorito
- ✅ **UI responsive** y adaptable a diferentes tamaños
- ✅ **Gestión de estados** (loading, success, error) con manejo visual
- ✅ **Persistencia local** con Hive (NoSQL)
- ✅ **Navegación** con rutas nombradas (GoRouter)
- ✅ **Null Safety** en todo el proyecto

## 🏗️ Arquitectura

### Clean Architecture + Vertical Slicing

El proyecto combina **Clean Architecture** (separación por capas) con **Vertical Slicing** (organización por features):

```
lib/
├── core/                            # Código compartido
│   ├── config/                      # Configuraciones
│   │   ├── app_router.dart         # GoRouter config
│   │   ├── app_theme.dart          # Tema Material 3
│   │   ├── database_config.dart    # Hive setup
│   │   └── injection_container.dart # GetIt DI
│   ├── constants/app_constants.dart
│   ├── errors/failures.dart
│   ├── usecases/usecase.dart
│   ├── utils/date_formatter.dart
│   └── widgets/                     # Widgets reutilizables
│       ├── error_view.dart
│       ├── loading_view.dart
│       └── empty_view.dart
│
└── features/                        # Features independientes
    ├── fixtures/                    # Feature: API Fixtures
    │   ├── data/                    # Capa de datos
    │   │   ├── datasources/         # Fuente de datos (JSON)
    │   │   ├── models/              # Modelos con JSON parsing
    │   │   └── repositories/        # Implementación
    │   ├── domain/                  # Capa de negocio
    │   │   ├── entities/            # Objetos puros
    │   │   ├── repositories/        # Contratos
    │   │   └── usecases/            # Casos de uso
    │   └── presentation/            # Capa de UI
    │       ├── cubit/               # ApiCubit + States
    │       ├── pages/               # Pantallas
    │       └── widgets/             # Widgets específicos
    │
    └── favorites/                   # Feature: Favoritos
        ├── data/
        │   ├── datasources/         # Hive datasource
        │   ├── models/              # Models con Hive adapter
        │   └── repositories/
        ├── domain/
        │   ├── entities/
        │   ├── repositories/
        │   └── usecases/            # 5 use cases (CRUD)
        └── presentation/
            ├── cubit/               # PreferenceCubit + States
            ├── pages/               # 3 pantallas
            └── widgets/
```

### Capas de Clean Architecture

1. **Presentation Layer** (`presentation/`)
   - Cubits para gestión de estado
   - Pages (pantallas)
   - Widgets específicos de UI

2. **Domain Layer** (`domain/`)
   - Entities (objetos de negocio puros)
   - Repository interfaces
   - Use Cases (lógica de negocio)

3. **Data Layer** (`data/`)
   - Repository implementations
   - Data sources (local/remote)
   - Models con serialización

## 🛣️ Rutas de Navegación

Implementadas con **GoRouter** según requisitos:

| Ruta | Descripción |
|------|-------------|
| `/` | Listado de fixtures desde la API |
| `/favorites` | Listado de favoritos guardados |
| `/favorites/new` | Crear nuevo favorito |
| `/favorites/:id` | Detalle de favorito específico |

## 🔧 Stack Tecnológico

### State Management
- **flutter_bloc 8.1.6** - BLoC/Cubit pattern
- **equatable 2.0.5** - Value equality

### Navigation
- **go_router 14.6.2** - Declarative routing

### Local Database
- **hive 2.2.3** - NoSQL local database
- **hive_flutter 1.1.0** - Flutter integration
- **hive_generator 2.0.1** - Code generation

### Dependency Injection
- **get_it 8.0.2** - Service locator

### HTTP & Caching
- **dio 5.7.0** - HTTP client (preparado para API real)
- **cached_network_image 3.4.1** - Image caching

### Utilities
- **intl 0.19.0** - Date formatting
- **uuid 4.5.1** - UUID generation

### Testing
- **bloc_test 9.1.7** - Cubit testing
- **mocktail 1.0.4** - Mocking

## 📦 Instalación

### Requisitos Previos
- Flutter SDK ≥ 3.8.0
- Dart SDK ≥ 3.8.0

### Pasos

1. **Clonar repositorio**
```bash
git clone <repo-url>
cd football_fixtures
```

2. **Instalar dependencias**
```bash
flutter pub get
```

3. **Generar código (Hive adapters)**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Ejecutar**
```bash
flutter run
```

### Plataformas Soportadas

```bash
flutter run -d android    # Android
flutter run -d ios        # iOS

```

## 🧪 Testing y Calidad

```bash
# Análisis estático
flutter analyze

# Tests
flutter test

# Coverage
flutter test --coverage

# Formatting
flutter format lib/
```

## 📡 Fuente de Datos

### API Simulada con JSON Local

**Archivo:** `/lib/api_fixtures_response.json`

Para cumplir con el **requisito de la prueba técnica** de consumir datos desde un servicio HTTP, implementé una **simulación de API** usando un archivo JSON local que se consume como si fuera una API externa:

```dart
// fixture_remote_datasource.dart
class FixtureRemoteDataSourceImpl implements FixtureRemoteDataSource {
  @override
  Future<List<FixtureModel>> getFixtures() async {
    // Simula llamada HTTP con delay
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Lee archivo JSON local como si fuera respuesta de API
    final String response = await rootBundle.loadString('lib/api_fixtures_response.json');
    final Map<String, dynamic> jsonData = json.decode(response);
    
    // Procesa la respuesta como API real
    final List<dynamic> fixturesJson = jsonData['response'];
    return fixturesJson.map((json) => FixtureModel.fromJson(json)).toList();
  }
}
```

**Beneficios de este enfoque:**
- ✅ **Cumple requisito** de consumo HTTP (patrón idéntico)
- ✅ **Fácil migración** a API real (solo cambiar endpoint)
- ✅ **Estados reales** (loading, success, error)
- ✅ **Testing completo** sin dependencias externas
- ✅ **Desarrollo offline** sin limitaciones de red

**Migración a API real:**
```dart
// Solo cambiar esta línea:
final response = await dio.get('https://api.football.com/fixtures');
// Por:
final String response = await rootBundle.loadString('lib/api_fixtures_response.json');
```

## 📚 Documentación Adicional

Para información más detallada sobre el proyecto, consulta estos archivos:

- 📐 **[ARCHITECTURE.md](./ARCHITECTURE.md)** - Documentación completa de la arquitectura del proyecto, patrones implementados y estructura de carpetas
- 🎯 **[DECISIONES_TECNICAS.md](./DECISIONES_TECNICAS.md)** - Análisis detallado de todas las decisiones técnicas, comparaciones de alternativas y justificaciones

## 🎯 Decisiones Técnicas

### 1. Clean Architecture + Vertical Slicing

**Por qué:** Combinar lo mejor de ambos mundos
- ✅ Separación de responsabilidades (capas)
- ✅ Alta cohesión (features auto-contenidas)
- ✅ Bajo acoplamiento (features independientes)
- ✅ Escalabilidad
- ✅ Testabilidad

**Alternativa rechazada:** Estructura sugerida en requisitos (splash/cubit/utils/view/widget) porque no escala bien y mezcla responsabilidades.

### 2. BLoC/Cubit sobre GetX

**Por qué:** Requisito + mejores prácticas
- ✅ Stream-based reactive programming
- ✅ Estados inmutables y predecibles
- ✅ Mejor para testing (bloc_test)
- ✅ Separación clara UI/lógica
- ✅ Recomendado oficialmente por Flutter

**Cubits implementados:**
- `FixturesCubit` (ApiCubit según requisitos)
- `FavoritesCubit` (PreferenceCubit según requisitos)

### 3. Hive sobre SQLite/Drift

**Por qué:** Performance + simplicidad
- ✅ **10x más rápido** que SQLite
- ✅ Type-safe con code generation
- ✅ API simple (sin SQL)
- ✅ Binario pequeño
- ✅ 100% Dart (mismo código en todas las plataformas)
- ✅ Perfecto para CRUD simple

### 4. GoRouter sobre Navigator 2.0

**Por qué:** DX (Developer Experience)
- ✅ API declarativa
- ✅ Type-safe parameters
- ✅ Deep linking ready
- ✅ Redirect/guards support
- ✅ Mantenido por equipo Flutter

### 5. GetIt (Service Locator Pattern)

**Por qué:** Simplicidad sin sacrificar funcionalidad
- ✅ Setup simple
- ✅ Sin code generation
- ✅ Lazy singletons
- ✅ Factory support
- ✅ Fácil mockear en tests

### 6. Repository Pattern + Use Cases

**Por qué:** Flexibilidad futura
- ✅ Abstrae origen de datos (fácil cambiar JSON → API)
- ✅ Use Cases reutilizables
- ✅ Testing independiente
- ✅ Single Responsibility
- ✅ Open/Closed Principle

### 7. Material Design 3

**Por qué:** UI moderna y consistente
- ✅ useMaterial3: true
- ✅ ColorScheme.fromSeed
- ✅ Theme unificado
- ✅ Dark mode ready

## 📱 Pantallas Implementadas

### 1. Fixtures List (`/`)
- Lista de todos los fixtures
- Búsqueda en tiempo real
- Pull-to-refresh
- Loading/Error/Empty states
- Tap para agregar a favoritos

### 2. Favorites List (`/favorites`)
- Lista de favoritos guardados
- Card con nombre custom + fixture info
- Opción eliminar con confirmación
- FAB para agregar nuevo
- Empty state con acción

### 3. Create Favorite (`/favorites/new`)
- Selector de fixture (dropdown)
- Input para nombre custom
- Validación de formulario
- Botones Cancel/Save
- Loading state al guardar

### 4. Favorite Detail (`/favorites/:id`)
- Nombre personalizado
- Logos de equipos (cached)
- Score completo (si disponible)
- Detalles: Liga, Fecha, Estadio, Árbitro
- Botón eliminar
- Información de creación

## 🎨 Características UI/UX

- ✅ Material Design 3
- ✅ Responsive layout (mobile/tablet/desktop)
- ✅ Loading indicators
- ✅ Error views con retry
- ✅ Empty states informativos
- ✅ Confirmaciones para acciones destructivas
- ✅ SnackBars para feedback
- ✅ Cached network images
- ✅ Smooth animations

## 📊 Estructura de Datos

### Fixture Entity
```dart
- id, referee, date
- venue (name, city)
- league (name, country, logo, season)
- teams (home/away: name, logo)
- goals (home, away, halftime)
- status
```

### Favorite Fixture Entity
```dart
- id (UUID)
- customName
- fixture (nested Fixture)
- createdAt, updatedAt
```
