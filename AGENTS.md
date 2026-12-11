# AGENTS.md

## Repository overview

- This is a Flutter starter application named Nexa-Assist.
- The app reads todo items from a Supabase `todos` table.
- Source code is in `lib/`; package dependencies and SDK constraints are in `pubspec.yaml`.
- Setup and run instructions are in `README.md`.

## Working instructions

- Keep changes focused, readable, and consistent with the existing Flutter/Dart style.
- Use Material 3 and existing widget patterns unless a task explicitly requires otherwise.
- Put Dart sources in `lib/` and test sources in `test/`.
- Update `README.md` when setup, configuration, or run instructions change.
- Do not add the Supabase `service_role` key or other secrets to source code.
- Preserve the app's two configuration states: configured Supabase and setup-required.
- Do not change Supabase table names or environment variable names without updating documentation and tests.

## Commands

```bash
flutter pub get
flutter analyze
flutter test
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT_ID.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_SUPABASE_CLIENT_KEY
```

## Validation

- Run `flutter analyze` after Dart changes.
- Run `flutter test` when tests exist or when behavior changes.
- For UI or Supabase changes, verify the relevant setup or connected state with Flutter tooling.
