# MyTravaly

MyTravaly is a demo Flutter app for booking hotels, resorts, and homestays, built using Clean Architecture and Google Sign-In.

## Feature

Google Sign-In authentication
Local search functionality
Clean Architecture (Domain / Data / Presentation layers)
Infinite scroll pagination
Cached image loading
Dependency injection for testability and modularity

## Tech Stack

Framework: Flutter
Architecture: Clean Architecture + BLoC Pattern

| Category             | Libraries                    |
| -------------------- | ---------------------------- |
| State Management     | `bloc`, `flutter_bloc`       |
| Dependency Injection | `injectable`, `get_it`       |
| Responsive UI        | `flutter_screenutil`         |
| Networking           | `dio`                        |
| Pagination           | `infinite_scroll_pagination` |
| Image Caching        | `cached_network_image`       |
| Authentication       | `google_sign_in`             |
| Local Storage        | `shared_preferences`         |

## Project Structure


lib/
├── core/
│   ├── di/                # Dependency injection setup
│   ├── error/             # Error handling
│   └── usecases/          # Common use cases or helpers
│
├── features/
│   ├── data/
│   │   ├── datasource/    # API and local data sources
│   │   ├── model/         # Data models
│   │   └── repositories/  # Repository implementations
│   │
│   ├── domain/
│   │   ├── entity/        # Business entities
│   │   ├── repositories/  # Repository interfaces
│   │   └── usecases/      # Feature-specific use cases
│   │
│   └── presentation/
│       ├── bloc/          # BLoC state management
│       ├── pages/         # UI screens and pages
│       ├── theme/         # App themes and styles
│       ├── utility/       # Common utilities
│       └── view_model/    # View models or controllers
│
├── firebase_options.dart  # Firebase configuration
└── main.dart              # App entry point
