import 'package:material_ui/material_ui.dart';

import 'calculator_engine.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  static const _background = Color(0xFF1C1C1E);
  static const _digitColor = Color(0xFF333333);
  static const _functionColor = Color(0xFFA5A5A5);
  static const _operatorColor = Color(0xFFFF9500);

  final _engine = CalculatorEngine();

  void _onPressed(String key) => setState(() => _engine.press(key));

  Widget _button(String label, {Color color = _digitColor, Color textColor = Colors.white}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          key: ValueKey('key_$label'),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.symmetric(vertical: 22),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          onPressed: () => _onPressed(label),
          child: Text(label, style: TextStyle(fontSize: 22, color: textColor)),
        ),
      ),
    );
  }

  Widget _function(String label) => _button(label, color: _functionColor, textColor: Colors.black);

  Widget _operator(String label) => _button(label, color: _operatorColor);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _engine.expression,
                      key: const ValueKey('expression'),
                      style: const TextStyle(fontSize: 20, color: Colors.grey),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _engine.display,
                        key: const ValueKey('display'),
                        style: const TextStyle(
                          fontSize: 56,
                          color: Colors.white,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(children: [_function('C'), _function('⌫'), _function('%'), _operator('÷')]),
                  Row(children: [_button('7'), _button('8'), _button('9'), _operator('×')]),
                  Row(children: [_button('4'), _button('5'), _button('6'), _operator('-')]),
                  Row(children: [_button('1'), _button('2'), _button('3'), _operator('+')]),
                  Row(children: [_button('±'), _button('0'), _button('.'), _operator('=')]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
