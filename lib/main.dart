import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'logic/calculator_logic.dart';
import 'screens/calculator_screen.dart';
import 'theme/app_colors.dart';

/// Entry point of the Flutter application.
void main() {
  runApp(const CalculatorLabApp());
}

/// Root widget that sets up state management and shared app styling.
class CalculatorLabApp extends StatelessWidget {
  const CalculatorLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider (from the `provider` package) creates one
    // instance of CalculatorLogic and makes it accessible to any screen below.
    return ChangeNotifierProvider(
      create: (_) => CalculatorLogic(),
      child: MaterialApp(
        title: 'Simple Calculator',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primaryBlue,
          ),
          scaffoldBackgroundColor: AppColors.lightBackground,
          useMaterial3: true,
        ),
        // Launch directly into the Calculator screen.
        home: const CalculatorScreen(),
      ),
    );
  }
}
