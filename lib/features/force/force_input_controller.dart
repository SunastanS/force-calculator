enum InputMode { normal, force }

class ForceInputController {
  String _digits = '';
  bool _enabled = false;
  int _index = 0;

  InputMode get mode => _enabled ? InputMode.force : InputMode.normal;

  bool get isEnabled => _enabled;

  void start(String digits) {
    if (digits.isEmpty) {
      disable();
      return;
    }
    _digits = digits;
    _enabled = true;
    _index = 0;
  }

  void disable() {
    _digits = '';
    _enabled = false;
    _index = 0;
  }

  String nextForcedDigit() {
    if (!_enabled || _digits.isEmpty) {
      return '0';
    }

    final digit = _digits[_index];
    _index += 1;

    if (_index >= _digits.length) {
      disable();
    }

    return digit;
  }
}
