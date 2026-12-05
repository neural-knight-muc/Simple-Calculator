import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Visual styles for each kind of button on the calculator keypad.
///
/// Using an enum makes button styling easy to read and avoids multiple booleans.
enum CalculatorButtonType {
  number,
  operator,
  equals,
  clear,
}

/// A single button in the calculator keypad grid.
class CalculatorButton extends StatelessWidget {
  const CalculatorButton({
    super.key,
    required this.label,
    required this.onTap,
    this.type = CalculatorButtonType.number,
  });

  final String label;
  final VoidCallback onTap;
  final CalculatorButtonType type;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: _backgroundColor(),
          foregroundColor: _textColor(),
          elevation: type == CalculatorButtonType.equals ? 2 : 0,
          shadowColor: AppColors.primaryBlue.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: _borderColor()),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 24,
            fontWeight: type == CalculatorButtonType.number
                ? FontWeight.w500
                : FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Color _backgroundColor() {
    switch (type) {
      case CalculatorButtonType.operator:
        return AppColors.primaryBlue.withOpacity(0.12);
      case CalculatorButtonType.equals:
        return AppColors.primaryBlue;
      case CalculatorButtonType.clear:
        return AppColors.darkText.withOpacity(0.08);
      case CalculatorButtonType.number:
        return AppColors.white;
    }
  }

  Color _textColor() {
    switch (type) {
      case CalculatorButtonType.operator:
        return AppColors.primaryBlue;
      case CalculatorButtonType.equals:
        return AppColors.white;
      case CalculatorButtonType.clear:
      case CalculatorButtonType.number:
        return AppColors.darkText;
    }
  }

  Color _borderColor() {
    switch (type) {
      case CalculatorButtonType.operator:
        return AppColors.primaryBlue.withOpacity(0.25);
      case CalculatorButtonType.equals:
        return AppColors.primaryBlue;
      case CalculatorButtonType.clear:
      case CalculatorButtonType.number:
        return AppColors.darkText.withOpacity(0.08);
    }
  }
}
