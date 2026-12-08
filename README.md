# Mini & Many

Cross-platform ordering app for Mini & Many, built with Flutter. Feature-first clean architecture, BLoC, full Arabic and English localization with RTL, and a real test suite.

The catalog is mock data behind repository contracts, so the UI and business rules already work against a stable interface and a real backend can be dropped in later.

**Live web demo:** https://hussienelmorsy.github.io/mini_many_project/

## Screenshots

From the live web demo at 390x844 (iPhone 12/13 size).

| Home | Menu | Cart | Orders |
| --- | --- | --- | --- |
| ![Home](docs/screenshots/home.png) | ![Menu](docs/screenshots/menu.png) | ![Cart](docs/screenshots/cart.png) | ![Orders](docs/screenshots/orders.png) |

The demo runs the mock catalog, so the menu is populated but the cart never leaves the browser and checkout is not wired to a backend.

## What it does

- Catalog browsing with categories, top-selling items and offers
- Cart with quantity control in a bottom sheet
- Home dashboard that switches between catalog, orders and profile
- Splash screen, onboarding video, then the main app
- Arabic and English, with the layout flipping to RTL for Arabic
- Responsive layout: compact on phones, a wider rail on desktop widths

## Architecture

Feature-first Clean Architecture, one folder per feature, each split into `domain`, `data` and `presentation`:

```
mini_many/
  lib/
    app/            app widget and the DI composition root
    core/           theme, router, responsive breakpoints, shared widgets, value objects
    features/
      catalog/      domain (entities, usecase, repository contract)
                    data (models, data source, repository implementation)
                    presentation (bloc, views, widgets)
      cart/         cart line entity, cart bloc, cart sheet
      home/         dashboard views and a navigation cubit
      onboarding/   video onboarding
      splash/       splash screen
      orders/       orders view
      profile/      profile view
    l10n/           intl_en.arb and intl_ar.arb
    generated/      generated localization delegate
  test/             unit and widget tests
  docs/architecture.md
```

Why it is laid out this way: presentation depends on `domain` contracts only, and `data` implements them. Nothing in `domain` imports Flutter or the data layer, so swapping the mock catalog for an HTTP client is a one-line change in `lib/app/di/app_dependency_scope.dart` without touching a single widget or business rule.

## State management

`flutter_bloc` with `equatable`. Each feature owns its state:

- Cart uses a bloc, because it has real transitions: add, increment, decrement, remove
- Catalog uses a bloc for loading, loaded and failure states
- Home tab switching uses a cubit, because it is a single value with no transitions

Events are `sealed class`es so every event type is exhaustive and visible in one file, and states are equatable so the UI rebuilds only on real change. Dependency injection is `MultiRepositoryProvider` at the composition root, so blocs receive a repository contract rather than a concrete implementation.

## Localization

`flutter_intl` generates the `S` delegate from `lib/l10n/intl_en.arb` and `lib/l10n/intl_ar.arb`. `MaterialApp.router` registers the delegates and supported locales, and text direction follows the locale, so Arabic renders right-to-left without per-widget direction code. The responsive test pumps both locales.

## Tests

- `test/app/app_test.dart`: the localization delegate supports English and Arabic, the app starts on the splash screen
- `test/features/cart/presentation/bloc/cart_bloc_test.dart`: cart bloc transitions
- `test/features/catalog/presentation/bloc/catalog_bloc_test.dart`: catalog loading states
- `test/features/home/presentation/screens/home_screen_responsive_test.dart`: home at 390x844 in English and in Arabic, and at 1280x900

```bash
cd mini_many
flutter test
```

## Run it

The Flutter project lives in `mini_many/`, so run every command from there:

```bash
cd mini_many
flutter pub get
flutter analyze
flutter run            # phone or emulator
flutter run -d chrome  # web
```

## Stack

Flutter (Dart SDK ^3.9), `flutter_bloc` 9, `equatable`, `go_router` 17, `intl` with `flutter_intl`, `video_player` for the onboarding video, `flutter_lints`.

## Honest limitations

This is a demo, not a shipped app:

- No authentication and no real user accounts
- No live inventory and no payment: the checkout action shows a "coming soon" message
- Cart and favourites are not persisted between launches
- The orders screen is a designed empty state, not a live order history
- The catalog comes from `MockCatalogDataSource`; there is no backend in this repo

Outside `mini_many/` the repository holds the brand logo files in `Logo/`, and in `media/` a screen recording of the app and the logo source PDF. The Flutter project itself is entirely inside `mini_many/`.
