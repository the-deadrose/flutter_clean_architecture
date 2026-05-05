# Advanced Clean Architecture

A production-ready Flutter template implementing **Clean Architecture** with **BLoC** state management, designed for scalable, testable, and maintainable mobile applications.

## Architecture

This project follows the **three-layer Clean Architecture** pattern with a strict dependency rule:

```
┌─────────────────────────────────┐
│         Presentation            │  BLoC / Cubit, Pages, Widgets
├─────────────────────────────────┤
│            Domain               │  Entities, Repository Contracts, Use Cases
├─────────────────────────────────┤
│             Data                │  Repository Impls, Data Sources, Models
└─────────────────────────────────┘
```

- **Domain** has zero external dependencies — only pure Dart, `dartz`, and `equatable`
- **Presentation** depends on Domain (never Data directly)
- **Data** depends on Domain (implements repository contracts)
- Layers are wired together via dependency injection (`GetIt`)

## Project Structure

```
lib/
├── main.dart
├── config/
│   ├── app.dart                          # Root widget (MaterialApp + ThemeCubit)
│   ├── di/
│   │   └── injection_container.dart      # GetIt service locator setup
│   └── routing/
│       └── app_router.dart               # GoRouter configuration
├── core/
│   ├── constants/
│   │   ├── api_endpoints.dart            # API base URL & endpoint paths
│   │   ├── app_constants.dart            # App name, timeouts, design dimensions
│   │   └── storage_keys.dart            # SharedPreferences key names
│   ├── errors/
│   │   ├── either.dart                   # Result<T> & ResultVoid type aliases
│   │   ├── exceptions.dart              # AppException hierarchy
│   │   └── failures.dart                # Failure hierarchy (Equatable)
│   ├── extensions/
│   │   └── extensions.dart              # String, Iterable, Num extensions
│   ├── network/
│   │   ├── base_remote_data_source.dart  # safeApiCall<T>() with error mapping
│   │   ├── dio_client.dart              # Dio wrapper with auth interceptor
│   │   └── network_info.dart            # Connectivity checker
│   ├── theme/
│   │   └── app_theme.dart               # Material 3 light/dark themes
│   ├── utils/
│   │   ├── base_bloc.dart               # BaseBloc with safeEmit()
│   │   ├── date_formatter.dart          # Date/time formatting helpers
│   │   ├── id_generator.dart            # UUID v4 generator
│   │   ├── logger.dart                  # AppLogger wrapper
│   │   └── usecase.dart                 # Abstract UseCase<T, P> + NoParams
│   └── widgets/
│       ├── empty_view.dart              # Reusable empty state
│       ├── error_view.dart              # Reusable error state with retry
│       └── loading_view.dart            # Reusable loading spinner
└── features/
    └── sample/                           # Template feature
        ├── data/
        │   ├── datasources/
        │   │   ├── sample_remote_data_source.dart
        │   │   └── sample_local_data_source.dart
        │   ├── models/
        │   │   └── sample_model.dart    # fromJson/toJson + toEntity/fromEntity
        │   └── repositories/
        │       └── sample_repository_impl.dart  # Offline-first strategy
        ├── domain/
        │   ├── entities/
        │   │   └── sample_entity.dart    # Pure domain entity (Equatable)
        │   ├── repositories/
        │   │   └── sample_repository.dart  # Abstract repository contract
        │   └── usecases/
        │       ├── get_sample_data.dart
        │       └── get_sample_detail.dart
        └── presentation/
            ├── bloc/
            │   ├── sample_bloc.dart
            │   ├── sample_event.dart
            │   ├── sample_state.dart
            │   └── theme_cubit.dart
            ├── pages/
            │   └── sample_page.dart
            └── widgets/
                └── sample_list_item.dart
```

## Key Patterns

| Pattern | Implementation |
|---------|---------------|
| **Repository** | Abstract contract in Domain, concrete impl in Data with offline-first caching |
| **Use Case** | Each business action is a single class extending `UseCase<T, P>` |
| **BLoC / Cubit** | Event-driven state management; `BaseBloc` provides `safeEmit()` to prevent closed-BLoC emissions |
| **Either / Functional Error Handling** | `Result<T>` alias for `Either<Failure, T>` — no exceptions leak across layers |
| **Offline-First** | Repository checks `NetworkInfo` → remote fetch with local cache → falls back to cache on offline |
| **Model-Entity Separation** | Models handle serialization (`fromJson`/`toJson`); Entities are pure Dart with no serialization logic |
| **Dependency Injection** | Manual `GetIt` service locator with ordered registration (externals → features → core) |

## Tech Stack

| Category | Package |
|----------|---------|
| State Management | `flutter_bloc`, `equatable` |
| Dependency Injection | `get_it` |
| Navigation | `go_router` |
| Networking | `dio`, `connectivity_plus` |
| Functional Programming | `dartz` |
| Local Storage | `shared_preferences`, `hive` |
| Code Generation | `freezed`, `json_serializable`, `build_runner` |
| UI | `flutter_screenutil`, `google_fonts`, `flutter_animate` |
| Testing | `bloc_test`, `mocktail` |
| Utilities | `logger`, `uuid`, `intl`, `path_provider` |

## Getting Started

### Prerequisites

- Flutter SDK `^3.11.4`
- Dart SDK `^3.11.4`

### Install & Run

```bash
# Clone the repository
git clone <repo-url>
cd advanced_clean_arch

# Install dependencies
flutter pub get

# Generate code (freezed, json_serializable, injectable)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### Running Tests

```bash
flutter test
```

## Creating a New Feature

Use the `sample` feature as a template:

1. Create a new folder under `lib/features/<feature_name>/`
2. Add the three layers: `domain/`, `data/`, `presentation/`
3. **Domain** — define entities, repository contracts, and use cases
4. **Data** — implement data sources (remote + local), models, and repository implementation
5. **Presentation** — create BLoC/Cubit, pages, and widgets
6. Register all dependencies in `lib/config/di/injection_container.dart`
7. Add routes in `lib/config/routing/app_router.dart`

## License

This project is for educational and personal use.