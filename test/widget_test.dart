import 'package:calculator_app/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('tapping keys updates the display', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    Text display() => tester.widget<Text>(find.byKey(const ValueKey('display')));
    expect(display().data, '0');

    for (final key in ['7', '×', '6', '=']) {
      await tester.tap(find.byKey(ValueKey('key_$key')));
      await tester.pump();
    }

    expect(display().data, '42');
  });
}
