class CalculatorEngine {
  String _display = '0';
  double? _leftOperand;
  String? _pendingOperator;
  bool _startNewInput = false;
  bool _hasError = false;

  String get display => _display;

  bool get hasError => _hasError;

  double? get displayNumber {
    if (_hasError) {
      return null;
    }
    return double.tryParse(_display);
  }

  void inputDigit(String digit) {
    if (_hasError) {
      clear();
    }
    if (_startNewInput || _display == '0') {
      _display = digit;
      _startNewInput = false;
      return;
    }
    _display += digit;
  }

  void inputDecimalPoint() {
    if (_hasError) {
      clear();
    }
    if (_startNewInput) {
      _display = '0.';
      _startNewInput = false;
      return;
    }
    if (!_display.contains('.')) {
      _display += '.';
    }
  }

  void setOperator(String operator) {
    if (_hasError) {
      clear();
    }
    final current = _toNumber(_display);
    if (_leftOperand == null) {
      _leftOperand = current;
    } else if (!_startNewInput && _pendingOperator != null) {
      final nextValue = _apply(_leftOperand!, current, _pendingOperator!);
      if (nextValue == null) {
        _setError();
        return;
      }
      _leftOperand = nextValue;
      _display = _format(nextValue);
    }
    _pendingOperator = operator;
    _startNewInput = true;
  }

  void evaluate() {
    if (_hasError || _pendingOperator == null) {
      return;
    }
    final right = _toNumber(_display);
    final left = _leftOperand ?? right;
    final result = _apply(left, right, _pendingOperator!);
    if (result == null) {
      _setError();
      return;
    }
    _display = _format(result);
    _leftOperand = result;
    _pendingOperator = null;
    _startNewInput = true;
  }

  void backspace() {
    if (_hasError) {
      clear();
      return;
    }
    if (_startNewInput) {
      return;
    }
    if (_display.length <= 1) {
      _display = '0';
      return;
    }
    _display = _display.substring(0, _display.length - 1);
    if (_display == '-' || _display.isEmpty) {
      _display = '0';
    }
  }

  void clear() {
    _display = '0';
    _leftOperand = null;
    _pendingOperator = null;
    _startNewInput = false;
    _hasError = false;
  }

  double _toNumber(String text) {
    return double.tryParse(text) ?? 0;
  }

  double? _apply(double left, double right, String operator) {
    switch (operator) {
      case '+':
        return left + right;
      case '-':
        return left - right;
      case '*':
        return left * right;
      case '/':
        if (right == 0) {
          return null;
        }
        return left / right;
      default:
        return null;
    }
  }

  String _format(double value) {
    final normalized = value.abs() < 1e-12 ? 0 : value;
    var text = normalized.toString();
    if (text.contains('e') || text.contains('E')) {
      return text;
    }
    if (text.contains('.')) {
      text = text.replaceFirst(RegExp(r'0+$'), '');
      text = text.replaceFirst(RegExp(r'\.$'), '');
    }
    return text;
  }

  void _setError() {
    _display = 'Error';
    _leftOperand = null;
    _pendingOperator = null;
    _startNewInput = false;
    _hasError = true;
  }
}
