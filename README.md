# Calculator App

An iOS-style calculator built with Flutter.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)
![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-555?style=flat)
[![Flutter CI](https://github.com/umair935/calculator-app/actions/workflows/flutter.yml/badge.svg)](https://github.com/umair935/calculator-app/actions/workflows/flutter.yml)

<img src="screenshots/calculator.png" width="260" alt="Calculator screenshot"/>

## Features

- Addition, subtraction, multiplication and division
- Chained operations (`2 + 3 × 4 =` gives `20`, evaluated left to right like a phone calculator)
- Percent, sign toggle, backspace and clear
- Pending operation shown above the result
- Clean results with no floating-point noise (`0.1 + 0.2` shows `0.3`)
- Division by zero shows `Error` instead of a wrong number
- Long results scale down to fit the screen

## Project structure

```
lib/
  calculator_engine.dart   calculation logic, no Flutter dependency
  main.dart                UI
test/
  calculator_engine_test.dart   unit tests for the engine
  widget_test.dart              taps keys and checks the display
```

The calculation logic is kept separate from the UI so it can be tested on its own.

## Getting started

```bash
git clone https://github.com/umair935/calculator-app.git
cd calculator-app
flutter pub get
flutter run
```

Run the tests:

```bash
flutter test
```

## CI

GitHub Actions runs `flutter analyze` and `flutter test` on every push and pull request, then builds the web version and uploads it as an artifact.

## Author

**Umair Aslam** · [GitHub](https://github.com/umair935) · [Portfolio](https://umair935-portfolio.vercel.app)
