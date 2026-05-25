import 'package:flutter/material.dart';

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
      theme: ThemeData.dark(),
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
  String display = '0';
  String firstNum = '';
  String operator = '';
  bool newNumber = false;

  void onButton(String value) {
    setState(() {
      if (value == 'C') {
        display = '0';
        firstNum = '';
        operator = '';
        newNumber = false;
      } else if (value == '⌫') {
        if (display.length > 1) {
          display = display.substring(0, display.length - 1);
        } else {
          display = '0';
        }
      } else if (['+', '-', '×', '÷'].contains(value)) {
        firstNum = display;
        operator = value;
        newNumber = true;
      } else if (value == '=') {
        double a = double.parse(firstNum);
        double b = double.parse(display);
        double result = 0;
        if (operator == '+') result = a + b;
        if (operator == '-') result = a - b;
        if (operator == '×') result = a * b;
        if (operator == '÷') result = b != 0 ? a / b : 0;
        display = result % 1 == 0
            ? result.toInt().toString()
            : result.toString();
        firstNum = '';
        operator = '';
        newNumber = false;
      } else if (value == '.') {
        if (!display.contains('.')) display += '.';
      } else {
        if (display == '0' || newNumber) {
          display = value;
          newNumber = false;
        } else {
          display += value;
        }
      }
    });
  }

  Widget btn(String label, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? const Color(0xFF333333),
            padding: const EdgeInsets.symmetric(vertical: 22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: () => onButton(label),
          child: Text(
            label,
            style: const TextStyle(fontSize: 22, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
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
                      firstNum.isEmpty ? '' : '$firstNum $operator',
                      style: const TextStyle(fontSize: 20, color: Colors.grey),
                    ),
                    Text(
                      display,
                      style: const TextStyle(fontSize: 52, color: Colors.white, fontWeight: FontWeight.w300),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(children: [
                    btn('C', color: const Color(0xFFA5A5A5)),
                    btn('⌫', color: const Color(0xFFA5A5A5)),
                    btn('%', color: const Color(0xFFA5A5A5)),
                    btn('÷', color: const Color(0xFFFF9500)),
                  ]),
                  Row(children: [btn('7'), btn('8'), btn('9'), btn('×', color: const Color(0xFFFF9500))]),
                  Row(children: [btn('4'), btn('5'), btn('6'), btn('-', color: const Color(0xFFFF9500))]),
                  Row(children: [btn('1'), btn('2'), btn('3'), btn('+', color: const Color(0xFFFF9500))]),
                  Row(children: [
                    btn('0'),
                    btn('.'),
                    btn('=', color: const Color(0xFFFF9500)),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}