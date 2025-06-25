# time - Mobile App

## Installation & Setup

1. Install dependencies
```bash
flutter pub get
```

2. Configure environment (if needed)
```bash
cp .env.example .env
```

3. Run the application
```bash
# For development
flutter run

# For web
flutter run -d chrome

# For specific device
flutter run -d [device-id]
```

## Development Commands
- `flutter test` - Run tests
- `flutter pub outdated` - Check for package updates
- `flutter clean` - Clean build files
- `flutter pub get` - Get dependencies
- `dart format .` - Format code
- `flutter analyze` - Analyze code

## Debugging
- Use Flutter DevTools for debugging
- Enable performance overlay: Flutter.PerformanceOverlay
- Monitor memory usage with Flutter Memory Monitor

## Production Build

1. Build for Android:
```bash
flutter build apk --release
# OR
flutter build appbundle --release
```

2. Build for iOS:
```bash
flutter build ios --release
```

3. Build for Web:
```bash
flutter build web --release
```