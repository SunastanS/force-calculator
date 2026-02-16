import 'package:flutter/material.dart';
import 'package:force_calculator/features/calculator/calculator_page.dart';

void main() {
  runApp(const ForceCalculatorApp());
}

class ForceCalculatorApp extends StatelessWidget {
  const ForceCalculatorApp({super.key, DateTime Function()? nowProvider})
    : nowProvider = nowProvider ?? DateTime.now;

  final DateTime Function() nowProvider;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD07C00),
          brightness: Brightness.dark,
        ),
      ),
      home: CalculatorPage(nowProvider: nowProvider),
    );
  }
}
