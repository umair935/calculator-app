/// Calculator state machine, kept free of Flutter so it can be unit tested.
class CalculatorEngine {
  static const int maxDigits = 15;
  static const String errorText = 'Error';

  String _display = '0';
  double? _accumulator;
  String? _operator;
  bool _startNewNumber = false;

  String get display => _display;

  /// Pending part of the calculation, e.g. "12 ×".
  String get expression =>
      _accumulator == null || _operator == null ? '' : '${format(_accumulator!)} $_operator';

  bool get hasError => _display == errorText;

  void press(String key) {
    if (hasError && key != 'C') {
      clear();
      if (!_isDigit(key) && key != '.') return;
    }

    switch (key) {
      case 'C':
        clear();
      case '⌫':
        _backspace();
      case '%':
        _setResult(_current / 100);
      case '±':
        _toggleSign();
      case '.':
        _decimal();
      case '+':
      case '-':
      case '×':
      case '÷':
        _setOperator(key);
      case '=':
        _equals();
      default:
        if (_isDigit(key)) _digit(key);
    }
  }

  void clear() {
    _display = '0';
    _accumulator = null;
    _operator = null;
    _startNewNumber = false;
  }

  double get _current => double.tryParse(_display) ?? 0;

  bool _isDigit(String key) => key.length == 1 && '0123456789'.contains(key);

  void _digit(String d) {
    if (_startNewNumber || _display == '0') {
      _display = d;
      _startNewNumber = false;
      return;
    }
    if (_display.replaceAll(RegExp(r'[-.]'), '').length >= maxDigits) return;
    _display += d;
  }

  void _decimal() {
    if (_startNewNumber) {
      _display = '0.';
      _startNewNumber = false;
    } else if (!_display.contains('.')) {
      _display += '.';
    }
  }

  void _backspace() {
    if (_startNewNumber) return;
    final shortened = _display.substring(0, _display.length - 1);
    _display = (shortened.isEmpty || shortened == '-') ? '0' : shortened;
  }

  void _toggleSign() {
    if (_display == '0') return;
    _display = _display.startsWith('-') ? _display.substring(1) : '-$_display';
  }

  void _setOperator(String op) {
    // Chain calculations: 2 + 3 + behaves like 5 +
    if (_operator != null && !_startNewNumber) {
      if (!_evaluate()) return;
    } else {
      _accumulator = _current;
    }
    _operator = op;
    _startNewNumber = true;
  }

  void _equals() {
    if (_operator == null || _accumulator == null) return;
    if (_startNewNumber) {
      // "5 + =" uses the left operand twice, like most phone calculators
      _display = format(_accumulator!);
    }
    if (!_evaluate()) return;
    _accumulator = null;
    _operator = null;
    _startNewNumber = true;
  }

  /// Applies the pending operator. Returns false if the result is an error.
  bool _evaluate() {
    final a = _accumulator!;
    final b = _current;
    double result;
    switch (_operator) {
      case '+':
        result = a + b;
      case '-':
        result = a - b;
      case '×':
        result = a * b;
      case '÷':
        if (b == 0) {
          clear();
          _display = errorText;
          return false;
        }
        result = a / b;
      default:
        return true;
    }
    _setResult(result);
    _accumulator = result;
    return true;
  }

  void _setResult(double value) {
    if (value.isNaN || value.isInfinite) {
      clear();
      _display = errorText;
      return;
    }
    _display = format(value);
    _startNewNumber = true;
  }

  /// Formats a number without float noise: 0.1 + 0.2 shows 0.3, 4.0 shows 4.
  static String format(double value) {
    final rounded = double.parse(value.toStringAsPrecision(12));
    if (rounded == rounded.truncateToDouble() && rounded.abs() < 1e15) {
      return rounded.toInt().toString();
    }
    return rounded.toString();
  }
}
