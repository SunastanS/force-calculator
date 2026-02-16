import 'package:force_calculator/features/calculator/calculator_engine.dart';
import 'package:force_calculator/features/force/force_input_controller.dart';

enum CalculatorInputType {
  digit,
  decimal,
  operator,
  equals,
  clear,
  backspace,
  tapAnywhere,
}

class CalculatorInput {
  const CalculatorInput._(this.type, [this.value = '']);

  final CalculatorInputType type;
  final String value;

  const CalculatorInput.digit(String digit)
    : this._(CalculatorInputType.digit, digit);

  const CalculatorInput.decimal() : this._(CalculatorInputType.decimal);

  const CalculatorInput.operator(String operator)
    : this._(CalculatorInputType.operator, operator);

  const CalculatorInput.equals() : this._(CalculatorInputType.equals);

  const CalculatorInput.clear() : this._(CalculatorInputType.clear);

  const CalculatorInput.backspace() : this._(CalculatorInputType.backspace);

  const CalculatorInput.tapAnywhere() : this._(CalculatorInputType.tapAnywhere);
}

class InputDispatcher {
  InputDispatcher({required this.engine, required this.forceController});

  final CalculatorEngine engine;
  final ForceInputController forceController;

  void handle(CalculatorInput input) {
    if (forceController.mode == InputMode.force) {
      final digit = forceController.nextForcedDigit();
      engine.inputDigit(digit);
      return;
    }

    switch (input.type) {
      case CalculatorInputType.digit:
        engine.inputDigit(input.value);
        break;
      case CalculatorInputType.decimal:
        engine.inputDecimalPoint();
        break;
      case CalculatorInputType.operator:
        engine.setOperator(input.value);
        break;
      case CalculatorInputType.equals:
        engine.evaluate();
        break;
      case CalculatorInputType.clear:
        engine.clear();
        break;
      case CalculatorInputType.backspace:
        engine.backspace();
        break;
      case CalculatorInputType.tapAnywhere:
        break;
    }
  }
}
