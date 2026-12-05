import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../logic/calculator_logic.dart';
import '../theme/app_colors.dart';
import '../widgets/calculator_button.dart';

/// Main calculator UI screen.
///
/// Uses `context.watch<CalculatorLogic>()` (from the `provider` package) to
/// listen for number/display updates, and `context.read<CalculatorLogic>()`
/// inside button callbacks to trigger actions without unnecessary rebuilds.
class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch CalculatorLogic so this screen rebuilds when displayText changes.
    final CalculatorLogic calculator = context.watch<CalculatorLogic>();

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.calculate_rounded, size: 24),
            SizedBox(width: 8),
            Text(
              'Simple Calculator',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          // Quick reset button in the AppBar as an example of an AppBar action.
          IconButton(
            tooltip: 'Reset Calculator',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => context.read<CalculatorLogic>().clear(),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Top display card showing the pending expression and current value.
                  _buildDisplayArea(calculator),
                  const SizedBox(height: 18),
                  // Bottom keypad grid built from five rows of buttons.
                  Expanded(
                    child: _buildKeypad(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the elevated display card at the top of the calculator.
  Widget _buildDisplayArea(CalculatorLogic calculator) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 136),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.darkText.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkText.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Header row with a small label on the left and pending math on the right.
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'DISPLAY',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: AppColors.darkText.withOpacity(0.4),
                ),
              ),
              Text(
                calculator.expressionText,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // FittedBox scales down very long numbers so they never overflow.
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(
              calculator.displayText,
              maxLines: 1,
              style: const TextStyle(
                fontSize: 52,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the 5-row grid of calculator buttons (0–9, +, -, ×, ÷, =, C, .).
  Widget _buildKeypad(BuildContext context) {
    // Use context.read inside button callbacks so taps call methods cleanly.
    final CalculatorLogic logic = context.read<CalculatorLogic>();

    return Column(
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 3,
                child: CalculatorButton(
                  label: 'C',
                  type: CalculatorButtonType.clear,
                  onTap: logic.clear,
                ),
              ),
              Expanded(
                child: CalculatorButton(
                  label: '÷',
                  type: CalculatorButtonType.operator,
                  onTap: () => logic.pressOperator('÷'),
                ),
              ),
            ],
          ),
        ),
        _buildButtonRow([
          CalculatorButton(label: '7', onTap: () => logic.pressDigit('7')),
          CalculatorButton(label: '8', onTap: () => logic.pressDigit('8')),
          CalculatorButton(label: '9', onTap: () => logic.pressDigit('9')),
          CalculatorButton(
            label: '×',
            type: CalculatorButtonType.operator,
            onTap: () => logic.pressOperator('×'),
          ),
        ]),
        _buildButtonRow([
          CalculatorButton(label: '4', onTap: () => logic.pressDigit('4')),
          CalculatorButton(label: '5', onTap: () => logic.pressDigit('5')),
          CalculatorButton(label: '6', onTap: () => logic.pressDigit('6')),
          CalculatorButton(
            label: '-',
            type: CalculatorButtonType.operator,
            onTap: () => logic.pressOperator('-'),
          ),
        ]),
        _buildButtonRow([
          CalculatorButton(label: '1', onTap: () => logic.pressDigit('1')),
          CalculatorButton(label: '2', onTap: () => logic.pressDigit('2')),
          CalculatorButton(label: '3', onTap: () => logic.pressDigit('3')),
          CalculatorButton(
            label: '+',
            type: CalculatorButtonType.operator,
            onTap: () => logic.pressOperator('+'),
          ),
        ]),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 2,
                child: CalculatorButton(
                  label: '0',
                  onTap: () => logic.pressDigit('0'),
                ),
              ),
              Expanded(
                child: CalculatorButton(
                  label: '.',
                  onTap: logic.pressDecimal,
                ),
              ),
              Expanded(
                child: CalculatorButton(
                  label: '=',
                  type: CalculatorButtonType.equals,
                  onTap: logic.pressEquals,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Helper to lay out four equal-width buttons in one row.
  Widget _buildButtonRow(List<Widget> buttons) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: buttons.map((button) => Expanded(child: button)).toList(),
      ),
    );
  }
}
