# Diagrama de Arquitectura - Football Fixtures App

## 📐 Arquitectura General

Este proyecto implementa **Clean Architecture** combinada con **Vertical Slicing** por features.

```
┌─────────────────────────────────────────────────────────────────────┐
│                         PRESENTATION LAYER                          │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │                          UI (Flutter)                         │  │
│  │  ┌────────────┐  ┌────────────┐  ┌────────────┐            │  │
│  │  │   Pages    │  │  Widgets   │  │   Dialogs  │            │  │
│  │  └─────┬──────┘  └──────┬─────┘  └──────┬─────┘            │  │
│  │        │                │                │                   │  │
│  │        └────────────────┴────────────────┘                   │  │
│  │                         │                                     │  │
│  │                    ┌────▼────┐                               │  │
│  │                    │  Cubit  │ (State Management)            │  │
│  │                    │ States  │                               │  │
│  │                    └────┬────┘                               │  │
│  └─────────────────────────┼──────────────────────────────────┘  │
└────────────────────────────┼──────────────────────────────────────┘
                             │
                    ┌────────▼────────┐
                    │  Use Cases      │  ← DOMAIN LAYER (Business Logic)
                    │  - GetFixtures  │
                    │  - SaveFavorite │
                    │  - etc.         │
                    └────────┬────────┘
                             │
                    ┌────────▼────────┐
                    │  Repositories   │  ← Interface (Contract)
                    │  (Interfaces)   │
                    └────────┬────────┘
                             │
┌────────────────────────────┼──────────────────────────────────────┐
│                       DATA LAYER                                   │
│                    ┌────────▼────────┐                            │
│                    │  Repository     │                            │
│                    │  Implementation │                            │
│                    └────────┬────────┘                            │
│                             │                                      │
│              ┌──────────────┴──────────────┐                      │
│              │                              │                      │
│     ┌────────▼────────┐          ┌─────────▼────────┐            │
│     │  Data Sources   │          │     Models       │            │
│     │  - Local (Hive) │          │  - JSON Mapping  │            │
│     │  - Remote (Dio) │          │  - Hive Adapters │            │
│     └─────────────────┘          └──────────────────┘            │
└────────────────────────────────────────────────────────────────────┘
```

## 🔄 Flujo de Datos

### Lectura (Fixtures desde JSON)
```
User Action → Page → Cubit → Use Case → Repository → Data Source → JSON File
                                                                         │
User sees data ← Page ← Cubit ← Entity ← Repository ← Model ←──────────┘
```

### Escritura (Guardar Favorito)
```
User Input → Page → Cubit → Use Case → Repository → Data Source → Hive DB
                                                                      │
Success feedback ← Page ← Cubit ← Use Case ← Repository ←───────────┘
```

## 🏗️ Estructura por Capas

### 1. Presentation Layer
**Responsabilidad:** UI y manejo de interacciones del usuario

```
presentation/
├── cubit/
│   ├── [feature]_cubit.dart    # Lógica de presentación
│   └── [feature]_state.dart    # Estados (Loading, Loaded, Error)
├── pages/
│   └── [feature]_page.dart     # Pantallas
└── widgets/
    └── [feature]_widget.dart   # Componentes reutilizables
```

**Características:**
- ✅ BlocBuilder/BlocConsumer para reactividad
- ✅ Estados inmutables con Equatable
- ✅ No lógica de negocio
- ✅ Solo llamadas a Cubits

### 2. Domain Layer
**Responsabilidad:** Lógica de negocio pura (sin dependencias de Flutter)

```
domain/
├── entities/
│   └── [feature]_entity.dart   # Objetos de negocio puros
├── repositories/
│   └── [feature]_repository.dart # Interfaces (contratos)
└── usecases/
    └── [action]_usecase.dart   # Casos de uso específicos
```

**Características:**
- ✅ 100% Dart puro (no Flutter)
- ✅ Entities inmutables
- ✅ Interfaces repository
- ✅ Un use case = una acción

### 3. Data Layer
**Responsabilidad:** Implementación de acceso a datos

```
data/
├── datasources/
│   ├── [feature]_local_datasource.dart   # Hive, SharedPrefs
│   └── [feature]_remote_datasource.dart  # API calls
├── models/
│   ├── [feature]_model.dart              # fromJson/toJson
│   └── [feature]_model.g.dart            # Generated code
└── repositories/
    └── [feature]_repository_impl.dart    # Implementación
```

**Características:**
- ✅ Implementa interfaces del domain
- ✅ Maneja serialización JSON
- ✅ Maneja persistencia local
- ✅ Mapea Model ↔ Entity

## 📦 Vertical Slicing por Features

Cada feature es auto-contenida:

```
features/
├── fixtures/           ← Feature 1
│   ├── data/
│   ├── domain/
│   └── presentation/
│
└── favorites/          ← Feature 2
    ├── data/
    ├── domain/
    └── presentation/
```

**Ventajas:**
- Alta cohesión (todo relacionado está junto)
- Bajo acoplamiento (features independientes)
- Fácil navegar el código
- Equipos pueden trabajar en paralelo
- Fácil extraer a paquetes separados

## 🔌 Dependency Injection

Usa **GetIt** como Service Locator:

```
┌─────────────────────────────────────┐
│     Injection Container (GetIt)     │
│                                     │
│  ┌────────────────────────────┐   │
│  │ Cubits (Factory)           │   │
│  │  - Nueva instancia c/vez   │   │
│  └────────────────────────────┘   │
│                                     │
│  ┌────────────────────────────┐   │
│  │ Use Cases (Singleton)      │   │
│  │  - Instancia única         │   │
│  └────────────────────────────┘   │
│                                     │
│  ┌────────────────────────────┐   │
│  │ Repositories (Singleton)   │   │
│  │  - Instancia única         │   │
│  └────────────────────────────┘   │
│                                     │
│  ┌────────────────────────────┐   │
│  │ Data Sources (Singleton)   │   │
│  │  - Instancia única         │   │
│  └────────────────────────────┘   │
└─────────────────────────────────────┘
```

**Registro en `injection_container.dart`:**
```dart
// Factories (nueva instancia cada vez)
sl.registerFactory(() => FixturesCubit(...))

// Singletons (instancia única)
sl.registerLazySingleton(() => GetFixturesUseCase(...))
sl.registerLazySingleton<Repository>(() => RepositoryImpl(...))
```

## 🛣️ Navegación (GoRouter)

```
┌─────────────────────────────────────────┐
│           App Router (GoRouter)         │
│                                         │
│  /                                      │
│  └─> Fixtures List                     │
│      ├─> BlocProvider<FixturesCubit>   │
│      └─> FixturesListPage               │
│                                         │
│  /favorites                             │
│  └─> Favorites List                    │
│      ├─> BlocProvider<FavoritesCubit>  │
│      └─> FavoritesListPage              │
│                                         │
│  /favorites/new                         │
│  └─> Create Favorite                   │
│      ├─> MultiBlocProvider             │
│      │    ├─> FixturesCubit            │
│      │    └─> FavoritesCubit           │
│      └─> CreateFavoritePage             │
│                                         │
│  /favorites/:id                         │
│  └─> Favorite Detail                   │
│      ├─> BlocProvider<FavoritesCubit>  │
│      └─> FavoriteDetailPage             │
└─────────────────────────────────────────┘
```

## 💾 Persistencia Local (Hive)

```
┌────────────────────────────────────────────┐
│          Hive Database                     │
│                                            │
│  ┌──────────────────────────────────────┐ │
│  │  Box: favorites_box                  │ │
│  │  Type: FavoriteFixtureModel          │ │
│  │                                      │ │
│  │  Key: String (UUID)                  │ │
│  │  Value: FavoriteFixtureModel         │ │
│  │  ┌────────────────────────────────┐ │ │
│  │  │ - id: String                   │ │ │
│  │  │ - customName: String           │ │ │
│  │  │ - fixtureJson: Map             │ │ │
│  │  │ - createdAt: DateTime          │ │ │
│  │  │ - updatedAt: DateTime          │ │ │
│  │  └────────────────────────────────┘ │ │
│  └──────────────────────────────────────┘ │
└────────────────────────────────────────────┘

Adapter generado con build_runner:
- FavoriteFixtureModelAdapter
- TypeId: 0
```

## 🎭 Gestión de Estado (BLoC/Cubit)

### Fixtures Feature

```
┌────────────────────────────────────────────┐
│         FixturesCubit (ApiCubit)           │
│                                            │
│  States:                                   │
│  ├─> FixturesInitial                      │
│  ├─> FixturesLoading                      │
│  ├─> FixturesLoaded(fixtures, filtered)  │
│  └─> FixturesError(message)               │
│                                            │
│  Methods:                                  │
│  ├─> loadFixtures()                       │
│  ├─> searchFixtures(query)                │
│  ├─> refresh()                            │
│  └─> clearSearch()                        │
└────────────────────────────────────────────┘
```

### Favorites Feature

```
┌────────────────────────────────────────────┐
│      FavoritesCubit (PreferenceCubit)      │
│                                            │
│  States:                                   │
│  ├─> FavoritesInitial                     │
│  ├─> FavoritesLoading                     │
│  ├─> FavoritesLoaded(favorites)           │
│  ├─> FavoritesSaving                      │
│  ├─> FavoritesSaved(message)              │
│  ├─> FavoritesDeleting                    │
│  ├─> FavoritesDeleted(message)            │
│  └─> FavoritesError(message)              │
│                                            │
│  Methods:                                  │
│  ├─> loadFavorites()                      │
│  ├─> saveFavorite(fixture, name)          │
│  ├─> updateFavorite(id, name)             │
│  ├─> deleteFavorite(id)                   │
│  └─> refresh()                            │
└────────────────────────────────────────────┘
```

## 🔐 Principios SOLID Aplicados

### Single Responsibility
- Cada clase tiene una única responsabilidad
- Use Cases hacen una sola cosa
- Repositories manejan solo acceso a datos

### Open/Closed
- Fácil extender (agregar nuevos features)
- No modificar código existente
- Interfaces permiten múltiples implementaciones

### Liskov Substitution
- Interfaces repository intercambiables
- Mock vs Real implementations en tests

### Interface Segregation
- Repository interfaces específicos por feature
- No interfaces gordas

### Dependency Inversion
- Capas superiores dependen de abstracciones
- Domain define interfaces
- Data implementa

