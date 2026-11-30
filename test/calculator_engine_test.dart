import 'package:calculator_app/calculator_engine.dart';
import 'package:flutter_test/flutter_test.dart';

CalculatorEngine run(String keys) {
  final engine = CalculatorEngine();
  for (final key in keys.split(' ')) {
    engine.press(key);
  }
  return engine;
}

void main() {
  group('basic operations', () {
    test('addition', () => expect(run('1 2 + 3 =').display, '15'));
    test('subtraction to negative', () => expect(run('3 - 8 =').display, '-5'));
    test('multiplication', () => expect(run('6 × 7 =').display, '42'));
    test('division with decimals', () => expect(run('1 ÷ 4 =').display, '0.25'));
  });

  group('edge cases', () {
    test('no floating point noise', () => expect(run('0 . 1 + 0 . 2 =').display, '0.3'));
    test('divide by zero shows error', () => expect(run('5 ÷ 0 =').display, 'Error'));
    test('typing after error starts fresh', () => expect(run('5 ÷ 0 = 7').display, '7'));
    test('equals without operator does nothing', () => expect(run('9 =').display, '9'));
    test('chained operations', () => expect(run('2 + 3 × 4 =').display, '20'));
    test('changing operator keeps first number', () => expect(run('8 + - 3 =').display, '5'));
    test('repeat operand on empty right side', () => expect(run('5 + =').display, '10'));
    test('only one decimal point', () => expect(run('1 . . 5').display, '1.5'));
    test('digit after result starts new number', () => expect(run('2 + 2 = 9').display, '9'));
  });

  group('function keys', () {
    test('percent', () => expect(run('5 0 %').display, '0.5'));
    test('toggle sign', () => expect(run('7 ±').display, '-7'));
    test('backspace', () => expect(run('1 2 3 ⌫').display, '12'));
    test('backspace on negative single digit', () => expect(run('4 ± ⌫').display, '0'));
    test('clear resets expression', () {
      final engine = run('9 + 1 C');
      expect(engine.display, '0');
      expect(engine.expression, '');
    });
  });

  test('expression shows pending operation', () => expect(run('1 2 ×').expression, '12 ×'));
}
