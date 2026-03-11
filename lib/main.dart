import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = "0";
  double num1 = 0;
  double num2 = 0;
  String operator = "";
  void buttonPressed(String value) {
    setState(() {
      if (value == "C") {
        display = "0";
        num1 = 0;
        num2 = 0;
        operator = "";
      }
      else if (value == "+" || value == "-" || value == "×" || value == "÷") {
        num1 = double.parse(display);
        operator = value;
        display = "0";
      }
      else if (value == "=") {
        num2 = double.parse(display);
        if (operator == "+") {
          display = (num1 + num2).toString();
        }
        if (operator == "-") {
          display = (num1 - num2).toString();
        }
        if (operator == "×") {
          display = (num1 * num2).toString();
        }

        if (operator == "÷") {
          display = (num1 / num2).toString();
        }

      }
      else {
        if (display == "0") {
          display = value;
        } else {
          display = display + value;
        }
      }
    });
  }
  Widget calcButton(String text) {
    return GestureDetector(
      onTap: () => buttonPressed(text),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.blueGrey,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 30,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        title: Text('Calculator'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            /// Display Screen
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(20),
                child: Text(
                  display,
                  style: const TextStyle(
                    fontSize: 48,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            /// Buttons Grid (Responsive)
            Expanded(
              flex: 5,
              child: GridView.count(
                crossAxisCount: 4,
                padding: const EdgeInsets.all(12),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [

                  calcButton("7"),
                  calcButton("8"),
                  calcButton("9"),
                  calcButton("÷"),

                  calcButton("4"),
                  calcButton("5"),
                  calcButton("6"),
                  calcButton("×"),

                  calcButton("1"),
                  calcButton("2"),
                  calcButton("3"),
                  calcButton("-"),

                  calcButton("AC"),
                  calcButton("0"),
                  calcButton("="),
                  calcButton("+"),

                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}