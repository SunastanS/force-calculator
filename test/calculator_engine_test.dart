import 'package:flutter_test/flutter_test.dart';
import 'package:force_calculator/features/calculator/calculator_engine.dart';

void main() {
  group('CalculatorEngine', () {
    test('evaluates chained operations', () {
      final engine = CalculatorEngine();

      engine.inputDigit('1');
      engine.inputDigit('2');
      engine.setOperator('+');
      engine.inputDigit('3');
      engine.evaluate();

      expect(engine.display, '15');

      engine.setOperator('*');
      engine.inputDigit('2');
      engine.evaluate();

      expect(engine.display, '30');
    });

    test('handles decimal math', () {
      final engine = CalculatorEngine();

      engine.inputDigit('1');
      engine.inputDecimalPoint();
      engine.inputDigit('2');
      engine.setOperator('+');
      engine.inputDigit('3');
      engine.inputDecimalPoint();
      engine.inputDigit('4');
      engine.evaluate();

      expect(engine.display, '4.6');
    });

    test('shows error on division by zero', () {
      final engine = CalculatorEngine();

      engine.inputDigit('8');
      engine.setOperator('/');
      engine.inputDigit('0');
      engine.evaluate();

      expect(engine.display, 'Error');

      engine.inputDigit('7');
      expect(engine.display, '7');
    });
  });
}
