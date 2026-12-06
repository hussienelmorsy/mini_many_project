# Project architecture

## Directory map

```text
lib/
├── app/
│   ├── app.dart
│   └── di/                         # Composition root and dependency wiring
├── core/
│   ├── constants/
│   ├── domain/value_objects/
│   ├── responsive/
│   ├── router/
│   ├── theme/
│   ├── utils/
│   └── widgets/
├── features/
│   └── <feature>/
│       ├── data/
│       │   ├── data_sources/
│       │   ├── models/
│       │   └── repositories/
│       ├── domain/
│       │   ├── entities/
│       │   ├── repositories/
│       │   └── usecases/
│       └── presentation/
│           ├── bloc/ or cubit/
│           ├── screens/
│           ├── views/
│           └── widgets/
├── generated/                     # Generated localization; never edit by hand
├── l10n/                          # Translation source files
└── main.dart
```

Features only include the layers they currently need. For example, a static
onboarding feature can contain only `presentation/`. Data and domain layers
should be added when real behavior exists, not as empty folders.

## Dependency rules

1. `presentation` may depend on `domain` and shared `core` UI utilities.
2. `data` implements contracts declared in `domain`.
3. `domain` must not depend on `data` or `presentation`.
4. Cross-feature concrete implementations are wired only in `app/di`.
5. Widgets never read JSON or call a remote API directly.
6. BLoC/Cubit owns mutable UI state and business interactions.

## Naming rules

- Files and directories use `lower_snake_case`.
- Types use `UpperCamelCase`.
- BLoC files use `<feature>_bloc.dart`, `<feature>_event.dart`, and
  `<feature>_state.dart`.
- A route-level widget is a `Screen`; a tab or screen section is a `View`.
- Small reusable UI components are `Widget`s.
- API/local/mock providers are named `DataSource`.
- Repository contracts live in `domain`; implementations live in `data`.

## Tests

The `test/` tree mirrors the production feature and layer:

```text
test/features/<feature>/<layer>/...
```

Run `flutter analyze` and `flutter test` before producing a demo build.
