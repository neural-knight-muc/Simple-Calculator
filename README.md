# Simple Calculator — Flutter Lab

A beginner-friendly, runnable Flutter application designed as a first-session hands-on lab for first-year university students. It demonstrates clean UI construction, separation of business logic from widgets, and two essential Flutter packages (`provider` and `intl`).

---

## Features

- **Clean Calculator UI**: Styled `AppBar` with a quick reset action, an elevated display card showing the pending expression and formatted result, and a responsive 5-row keypad (`0–9`, `+`, `-`, `×`, `÷`, `.`, `=`, `C`).
- **Separated Architecture**: Arithmetic state lives in `CalculatorLogic` (`ChangeNotifier`) rather than inside widget classes.
- **Number Formatting**: Large numbers are automatically formatted with thousand separators (e.g., `1,234`) using `intl`.
- **Safe Edge-Case Handling**:
  - Dividing by zero displays `Error` without crashing and resets cleanly on the next digit press.
  - Pressing operators in sequence (e.g., `+` followed by `-`) swaps the pending operator instead of breaking the calculation.
  - Duplicate decimal points in the same number are prevented.
- **Restrained Color Palette**: Consistent, accessible styling built from three core colors (`primaryBlue`, `lightBackground`, and `darkText`, plus `white`).

---

## Packages Used

| Package | Version | Purpose in This Project |
| --- | --- | --- |
| `flutter` | SDK | Core Material Design widgets, layout primitives (`Row`, `Column`, `Expanded`), and app scaffolding. |
| `provider` | `^6.1.5+1` | Simple state management (`ChangeNotifierProvider`, `context.watch`, `context.read`) to separate calculator logic from UI widgets. |
| `intl` | `^0.20.2` | Provides `NumberFormat` to format numbers with thousand separators cleanly without manual string manipulation. |

---

## Project Structure

```text
calulator_app/
├── pubspec.yaml                       # Project metadata and package dependencies
├── lib/
│   ├── main.dart                      # App entry point, Provider setup, and MaterialApp theme
│   ├── theme/
│   │   └── app_colors.dart            # Centralized 3-color palette constants
│   ├── logic/
│   │   └── calculator_logic.dart      # Calculator state, arithmetic, formatting, and edge cases
│   ├── widgets/
│   │   └── calculator_button.dart     # Reusable keypad button with CalculatorButtonType styling
│   └── screens/
│       └── calculator_screen.dart     # Main screen with AppBar, display card, and button grid
└── test/
    └── widget_test.dart               # Unit tests for CalculatorLogic and widget tests for UI
```

---

## Color Palette

| Role | Name | Hex |
| --- | --- | --- |
| Primary Accent | `AppColors.primaryBlue` | `#2563EB` |
| Light Neutral | `AppColors.lightBackground` | `#F3F4F6` |
| Dark Neutral | `AppColors.darkText` | `#1E293B` |
| Surface / Contrast | `AppColors.white` | `#FFFFFF` |

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.5.2`)
- An Android/iOS emulator, connected physical device, Chrome, or desktop target

### Run Locally

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```
2. **Verify available devices**:
   ```bash
   flutter devices
   ```
3. **Launch the app**:
   ```bash
   flutter run
   ```

---

## Testing & Verification

Run static analysis and the unit/widget test suite from the project root:

```bash
flutter analyze
flutter test
```

The test suite in `test/widget_test.dart` covers:
- Basic arithmetic and `intl` number formatting
- Decimal input and duplicate-decimal prevention
- Division by zero (`Error` state and recovery)
- Sequential operator replacement
- `CalculatorScreen` `AppBar`, keypad interaction, and reset button behavior

---

## Suggested Lab Extensions

Once the base app runs, students can practice extending it by:
1. Adding a backspace (`⌫`) button to remove the last typed digit.
2. Adding a percentage (`%`) or sign-toggle (`+/-`) button in `CalculatorLogic`.
3. Adding a dark-mode color toggle using `AppColors` and `Provider`.
