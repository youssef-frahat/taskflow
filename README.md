# TaskFlow

A modern, production-ready Flutter to-do list app built with Clean Architecture, Riverpod, Hive, and Go Router.

## Run

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter test
flutter analyze
```

## Project Structure

```
lib/
├── core/           # Theme, routing, constants, utilities
├── features/
│   ├── tasks/      # Task CRUD, search, filters
│   └── settings/   # Theme mode, about, rate app
├── services/       # Hive storage, AdMob stub
├── widgets/        # Shared UI components
└── main.dart
```

## Store Release

See release checklist in project documentation or ask the agent for ASO, icon, and screenshot guidance.
