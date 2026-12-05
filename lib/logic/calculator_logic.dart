import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

/// Holds the calculator's state and arithmetic logic, separated from the UI.
///
/// Extends [ChangeNotifier] (used with the `provider` package) so any screen
/// listening to this class updates automatically whenever [notifyListeners]
/// is called.
class CalculatorLogic extends ChangeNotifier {
  // Formatter from the `intl` package that adds thousand separators (1,234).
  final NumberFormat _integerFormatter = NumberFormat('#,##0', 'en_US');

  // Unformatted text representing the number currently shown on screen.
  String _rawInput = '0';

  // The first number saved when the user taps an operator (+, -, ×, ÷).
  double? _firstNumber;

  // The pending operator waiting for the second number.
  String? _operator;

  // True right after pressing an operator or '=', so the next digit starts fresh.
  bool _shouldResetInput = false;

  // True when an invalid math operation (like dividing by zero) occurs.
  bool _hasError = false;

  /// Formatted text shown on the main calculator display.
  String get displayText => _formatForDisplay(_rawInput);

  /// Small helper text above the display showing the pending operation.
  String get expressionText {
    if (_firstNumber == null || _operator == null) {
      return '';
    }
    final String formattedFirst = _formatForDisplay(
      _doubleToRawString(_firstNumber!),
    );
    return '$formattedFirst $_operator';
  }

  /// Handles tapping a digit button ('0' through '9').
  void pressDigit(String digit) {
    // If an error is on screen, start a clean calculation automatically.
    if (_hasError) {
      clear();
    }

    if (_shouldResetInput) {
      _rawInput = digit;
      _shouldResetInput = false;
    } else if (_rawInput == '0') {
      // Replace the initial '0' instead of showing '05'.
      _rawInput = digit;
    } else if (_rawInput.length < 15) {
      _rawInput += digit;
    }

    notifyListeners();
  }

  /// Handles tapping the decimal point ('.') button.
  void pressDecimal() {
    if (_hasError) {
      clear();
    }

    if (_shouldResetInput) {
      _rawInput = '0.';
      _shouldResetInput = false;
    } else if (!_rawInput.contains('.')) {
      // Only add '.' if the current number does not already have one.
      _rawInput += '.';
    }

    notifyListeners();
  }

  /// Handles tapping one of the four operators ('+', '-', '×', '÷').
  void pressOperator(String nextOperator) {
    if (_hasError) {
      return;
    }

    // Edge case: pressing operators in sequence (e.g., '+' then '-').
    // Because the user has not entered a second number yet, simply swap
    // the pending operator instead of running a calculation.
    if (_operator != null && _shouldResetInput) {
      _operator = nextOperator;
      notifyListeners();
      return;
    }

    // If a full operation (firstNumber + operator + secondNumber) is ready,
    // calculate the running total before storing the new operator.
    if (_firstNumber != null && _operator != null) {
      final double secondNumber = double.tryParse(_rawInput) ?? 0;
      final double? result = _calculate(_firstNumber!, secondNumber, _operator!);

      if (result == null) {
        _setErrorState();
        return;
      }

      _rawInput = _doubleToRawString(result);
      _firstNumber = result;
    } else {
      _firstNumber = double.tryParse(_rawInput) ?? 0;
    }

    _operator = nextOperator;
    _shouldResetInput = true;
    notifyListeners();
  }

  /// Handles tapping the equals ('=') button.
  void pressEquals() {
    if (_hasError || _firstNumber == null || _operator == null) {
      return;
    }

    final double secondNumber = double.tryParse(_rawInput) ?? 0;
    final double? result = _calculate(_firstNumber!, secondNumber, _operator!);

    if (result == null) {
      _setErrorState();
      return;
    }

    _rawInput = _doubleToRawString(result);
    _firstNumber = null;
    _operator = null;
    _shouldResetInput = true;
    notifyListeners();
  }

  /// Resets the calculator back to its initial '0' state.
  void clear() {
    _rawInput = '0';
    _firstNumber = null;
    _operator = null;
    _shouldResetInput = false;
    _hasError = false;
    notifyListeners();
  }

  /// Performs basic arithmetic and returns null on division by zero.
  double? _calculate(double first, double second, String operator) {
    switch (operator) {
      case '+':
        return first + second;
      case '-':
        return first - second;
      case '×':
        return first * second;
      case '÷':
        if (second == 0) {
          return null; // Prevent crashing or returning Infinity on divide by zero.
        }
        return first / second;
      default:
        return second;
    }
  }

  /// Puts the calculator into a safe error state until the user clears or types.
  void _setErrorState() {
    _hasError = true;
    _rawInput = 'Error';
    _firstNumber = null;
    _operator = null;
    _shouldResetInput = true;
    notifyListeners();
  }

  /// Converts a calculated double into a clean string without extra '.0' zeros.
  String _doubleToRawString(double value) {
    if (value.isNaN || value.isInfinite) {
      return 'Error';
    }
    if (value == 0) {
      return '0';
    }
    if (value.abs() >= 1e12) {
      return value.toStringAsExponential(4);
    }

    // Round to 8 decimal places to avoid floating-point noise (e.g. 0.1 + 0.2).
    final String fixed = value.toStringAsFixed(8);
    return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
  }

  /// Formats an unformatted number string with commas while preserving typed decimals.
  String _formatForDisplay(String raw) {
    if (raw == 'Error' || raw.contains('e')) {
      return raw;
    }

    final List<String> parts = raw.split('.');
    final int? wholePart = int.tryParse(parts[0]);
    if (wholePart == null) {
      return raw;
    }

    // Preserve '-0' for negative decimals between -1 and 0 (e.g., '-0.5').
    final String formattedWhole =
        parts[0] == '-0' ? '-0' : _integerFormatter.format(wholePart);
    if (parts.length == 2) {
      return '$formattedWhole.${parts[1]}';
    }
    return formattedWhole;
  }
}
