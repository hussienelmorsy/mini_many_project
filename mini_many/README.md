# Mini & Many

Cross-platform Flutter ordering application for Mini & Many.

The app currently uses mock catalog data behind repository contracts. A Zyda
API, custom backend, or local database can replace the mock implementation from
the application dependency scope without changing the UI or business rules.

## Commands

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Architecture

The project follows feature-first Clean Architecture with BLoC for state
management. See [docs/architecture.md](docs/architecture.md) for the directory
map, dependency rules, and naming conventions.

## Demo limitations

Authentication, live inventory, payment, order submission, and delivery
tracking remain disconnected until a production backend is selected.
