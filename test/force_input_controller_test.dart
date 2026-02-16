import 'package:flutter_test/flutter_test.dart';
import 'package:force_calculator/features/calculator/calculator_engine.dart';
import 'package:force_calculator/features/force/force_input_controller.dart';
import 'package:force_calculator/features/input/input_dispatcher.dart';

void main() {
  group('ForceInputController', () {
    test('emits digits in sequence and stops automatically', () {
      final force = ForceInputController();

      force.start('42');

      expect(force.nextForcedDigit(), '4');
      expect(force.isEnabled, isTrue);

      expect(force.nextForcedDigit(), '2');
      expect(force.isEnabled, isFalse);
    });

    test('dispatcher hijacks operators while force mode is enabled', () {
      final engine = CalculatorEngine();
      final force = ForceInputController();
      final dispatcher = InputDispatcher(
        engine: engine,
        forceController: force,
      );

      force.start('98');

      dispatcher.handle(const CalculatorInput.operator('+'));
      expect(engine.display, '9');

      dispatcher.handle(const CalculatorInput.operator('-'));
      expect(engine.display, '98');
      expect(force.isEnabled, isFalse);

      dispatcher.handle(const CalculatorInput.digit('7'));
      expect(engine.display, '987');
    });
  });
}
