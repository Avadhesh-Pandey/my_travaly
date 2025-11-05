# MyTravaly

MyTravaly is a demo Flutter app for booking hotels, resorts, and homestays, built using Clean Architecture and Google Sign-In.

<img width="200" alt="Screenshot_1762320582" src="https://github.com/user-attachments/assets/fb7e0521-9b09-4bc0-a54b-5bda96240244" />
&nbsp;
&nbsp;
<img width="200" alt="Screenshot_1762320721" src="https://github.com/user-attachments/assets/46330759-3c97-45df-b5fc-7e48b3201cf3" />

## Feature

<pre>
Google Sign-In authentication
Local search functionality
Clean Architecture (Domain / Data / Presentation layers)
Infinite scroll pagination
Cached image loading
Dependency injection for testability and modularity
</pre>  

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
<pre>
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
└── main.dart              # App entry point
</pre>  

