import 'package:calulator_app/logic/calculator_logic.dart';
import 'package:calulator_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CalculatorLogic unit tests', () {
    test('performs basic operations and formats large numbers', () {
      final logic = CalculatorLogic();

      logic.pressDigit('1');
      logic.pressDigit('0');
      logic.pressDigit('0');
      logic.pressDigit('0');
      logic.pressOperator('+');
      logic.pressDigit('2');
      logic.pressDigit('3');
      logic.pressDigit('4');
      logic.pressEquals();

      expect(logic.displayText, '1,234');
    });

    test('handles decimal input and avoids duplicate decimal points', () {
      final logic = CalculatorLogic();

      logic.pressDigit('1');
      logic.pressDecimal();
      logic.pressDecimal();
      logic.pressDigit('5');
      logic.pressOperator('+');
      logic.pressDigit('2');
      logic.pressDecimal();
      logic.pressDigit('5');
      logic.pressEquals();

      expect(logic.displayText, '4');
    });

    test('handles division by zero without crashing', () {
      final logic = CalculatorLogic();

      logic.pressDigit('8');
      logic.pressOperator('÷');
      logic.pressDigit('0');
      logic.pressEquals();

      expect(logic.displayText, 'Error');

      // Typing a digit after an error starts a fresh calculation.
      logic.pressDigit('9');
      expect(logic.displayText, '9');
    });

    test('replaces operator when operators are pressed in sequence', () {
      final logic = CalculatorLogic();

      logic.pressDigit('5');
      logic.pressOperator('+');
      logic.pressOperator('-');
      logic.pressDigit('2');
      logic.pressEquals();

      expect(logic.displayText, '3');
    });
  });

  group('CalculatorScreen UI widget tests', () {
    testWidgets('shows AppBar, performs calculation, and resets',
        (WidgetTester tester) async {
      await tester.pumpWidget(const CalculatorLabApp());

      // Starts directly on CalculatorScreen with the AppBar title.
      expect(find.text('Simple Calculator'), findsOneWidget);
      expect(find.text('0'), findsAtLeastNWidgets(1));

      // Perform 7 × 6 = 42 on the calculator UI.
      await tester.tap(find.text('7'));
      await tester.pump();
      await tester.tap(find.text('×'));
      await tester.pump();
      await tester.tap(find.text('6'));
      await tester.pump();
      await tester.tap(find.text('='));
      await tester.pump();

      expect(find.text('42'), findsOneWidget);

      // Tap the AppBar reset button to return display to '0'.
      await tester.tap(find.byIcon(Icons.refresh_rounded));
      await tester.pump();

      expect(find.text('42'), findsNothing);
      expect(find.text('0'), findsAtLeastNWidgets(2));
    });
  });
}
