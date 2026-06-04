# animais

Clube dos Animais — Flutter app.

## Data source: mock vs API

Repositories bind to in-memory mocks by default, so the app always runs offline.
To point it at the local API instead:

```bash
flutter run --dart-define=USE_API=true
```

The toggle lives in `lib/core/di/injection.dart`; both impls satisfy the same
interfaces. See `../api/README.md` for how to bring up the API (Postgres +
migrations + seed), and `lib/core/network/api_config.dart` for per-platform base
URLs (Android emulator uses `10.0.2.2`, iOS sim/web use `localhost`). Override
with `--dart-define=API_BASE_URL=...`.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
