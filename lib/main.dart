import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final num1Controller = TextEditingController();
  final num2Controller = TextEditingController();
  double result = 0;

  void calculate(String operation) {
    double a = double.tryParse(num1Controller.text) ?? 0;
    double b = double.tryParse(num2Controller.text) ?? 0;

    setState(() {
      if (operation == "+") result = a + b;
      if (operation == "-") result = a - b;
      if (operation == "*") result = a * b;
      if (operation == "/") result = b == 0 ? 0 : a / b;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: num1Controller,
              decoration: const InputDecoration(labelText: "Enter number 1"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: num2Controller,
              decoration: const InputDecoration(labelText: "Enter number 2"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () => calculate("+"), child: const Text("+")),
                ElevatedButton(onPressed: () => calculate("-"), child: const Text("-")),
                ElevatedButton(onPressed: () => calculate(""), child: const Text("")),
                ElevatedButton(onPressed: () => calculate("/"), child: const Text("/")),
              ],
            ),
            const SizedBox(height: 30),
            Text("Result: $result", style: const TextStyle(fontSize: 26)),
          ],
        ),
      ),
    );
  }
}