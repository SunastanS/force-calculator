import 'package:flutter/material.dart';
import 'package:force_calculator/features/calculator/calculator_engine.dart';
import 'package:force_calculator/features/force/force_input_controller.dart';
import 'package:force_calculator/features/input/input_dispatcher.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key, DateTime Function()? nowProvider})
    : nowProvider = nowProvider ?? DateTime.now;

  final DateTime Function() nowProvider;

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final CalculatorEngine _engine = CalculatorEngine();
  final ForceInputController _forceController = ForceInputController();
  late final InputDispatcher _dispatcher = InputDispatcher(
    engine: _engine,
    forceController: _forceController,
  );

  @override
  Widget build(BuildContext context) {
    final isForceEnabled = _forceController.isEnabled;
    return Scaffold(
      backgroundColor: const Color(0xFF101113),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Text(
                          _engine.display,
                          key: const Key('display'),
                          maxLines: 1,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 56,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        _buildRow([
                          _buildKey(
                            'C',
                            const CalculatorInput.clear(),
                            isUtility: true,
                          ),
                          _buildKey(
                            '⌫',
                            const CalculatorInput.backspace(),
                            isUtility: true,
                          ),
                          _buildKey(
                            '/',
                            const CalculatorInput.operator('/'),
                            isOperator: true,
                          ),
                          _buildKey(
                            '*',
                            const CalculatorInput.operator('*'),
                            isOperator: true,
                          ),
                        ]),
                        _buildRow([
                          _buildKey('7', const CalculatorInput.digit('7')),
                          _buildKey('8', const CalculatorInput.digit('8')),
                          _buildKey('9', const CalculatorInput.digit('9')),
                          _buildKey(
                            '-',
                            const CalculatorInput.operator('-'),
                            isOperator: true,
                            onLongPress: isForceEnabled
                                ? null
                                : () => _handleLongPressOperator('-'),
                          ),
                        ]),
                        _buildRow([
                          _buildKey('4', const CalculatorInput.digit('4')),
                          _buildKey('5', const CalculatorInput.digit('5')),
                          _buildKey('6', const CalculatorInput.digit('6')),
                          _buildKey(
                            '+',
                            const CalculatorInput.operator('+'),
                            isOperator: true,
                            onLongPress: isForceEnabled
                                ? null
                                : () => _handleLongPressOperator('+'),
                          ),
                        ]),
                        _buildRow([
                          _buildKey('1', const CalculatorInput.digit('1')),
                          _buildKey('2', const CalculatorInput.digit('2')),
                          _buildKey('3', const CalculatorInput.digit('3')),
                          _buildKey(
                            '=',
                            const CalculatorInput.equals(),
                            isOperator: true,
                          ),
                        ]),
                        _buildRow([
                          _buildKey('0', const CalculatorInput.digit('0')),
                          _buildKey('.', const CalculatorInput.decimal()),
                          _buildPlaceholder(),
                          _buildPlaceholder(),
                        ]),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (isForceEnabled)
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    _dispatcher.handle(const CalculatorInput.tapAnywhere());
                    setState(() {});
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildKey(
    String label,
    CalculatorInput input, {
    bool isOperator = false,
    bool isUtility = false,
    VoidCallback? onLongPress,
  }) {
    final baseColor = isOperator
        ? const Color(0xFFD07C00)
        : isUtility
        ? const Color(0xFF34373B)
        : const Color(0xFF1E2125);

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Material(
          color: baseColor,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            key: Key('btn_$label'),
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              _dispatcher.handle(input);
              setState(() {});
            },
            onLongPress: onLongPress,
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  color: isUtility ? const Color(0xFFF0F3F7) : Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return const Expanded(child: SizedBox.shrink());
  }

  Widget _buildRow(List<Widget> children) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(children: children),
      ),
    );
  }

  void _handleLongPressOperator(String operator) {
    final currentValue = (_engine.displayNumber ?? 0).truncate();
    final secretValue = _currentSecretValue();

    _dispatcher.handle(CalculatorInput.operator(operator));

    final shouldEnableForce =
        (operator == '+' && currentValue < secretValue) ||
        (operator == '-' && currentValue > secretValue);

    if (shouldEnableForce) {
      final difference = (secretValue - currentValue).abs();
      _forceController.start(difference.toString());
    } else {
      _forceController.disable();
    }

    setState(() {});
  }

  int _currentSecretValue() {
    final now = widget.nowProvider();
    final year = now.year.toString().padLeft(4, '0');
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    return int.parse('$year$month$day$hour$minute');
  }
}
