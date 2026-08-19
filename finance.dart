import 'package:flutter/material.dart';
import 'dart:math'; 

void main() => runApp(MaterialApp(home: Finance()));

class Finance extends StatefulWidget {
  @override
  _FinanceState createState() => _FinanceState();
}

class _FinanceState extends State<Finance> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  String result = "";

  void calculate(String operation) {
    double? n1 = double.tryParse(num1Controller.text);
    double? n2 = double.tryParse(num2Controller.text);

    setState(() {
      if (n1 == null || n2 == null) {
        result = "Erreur: entrez des nombres valides";
      } 
      else if (operation == "+") {
        result = "Result: ${n1 + n2}";
      } 
      else if (operation == "-") {
        if (n1 < n2) {
          result = "Erreur: n1 doit être >= n2";
        } else {
          result = "Result: ${n1 - n2}";
        }
      } 
      else if (operation == "*") {
        result = "Result: ${n1 * n2}";
      } 
      else if (operation == "/") {
        if (n2 == 0) {
          result = "Erreur: division par zéro";
        } else {
          result = "Result: ${n1 / n2}";
        }
      } 
      else if (operation == "^") {
        result = "Result: ${pow(n1, n2)}";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isError = result.startsWith("Erreur");

    return Scaffold(
      appBar: AppBar(title: Text("Simple Calculator")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            SizedBox(
              width: 500,
              child: TextField(
                controller: num1Controller,
                decoration: InputDecoration(labelText: "Number 1",
                labelStyle: TextStyle(
                    fontSize: 20,
                      fontWeight: FontWeight.bold,
                )
                ),
              ),
            ),

            SizedBox(
              width: 500,
              child: TextField(
                controller: num2Controller,
                decoration: InputDecoration(
                  labelText: "Number 2",
                labelStyle: TextStyle(
                    fontSize: 20,
                      fontWeight: FontWeight.bold,
                )),
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                ElevatedButton(
                  onPressed: () => calculate("+"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: Image.asset("img/ajouter.png", width: 24, height: 24),
                ),

                ElevatedButton(
                  onPressed: () => calculate("-"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  child: Image.asset("img/moins.png", width: 24, height: 24),
                ),

                ElevatedButton(
                  onPressed: () => calculate("*"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                  child: Image.asset("img/multiplication.png", width: 24, height: 24),
                ),

                ElevatedButton(
                  onPressed: () => calculate("/"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: Image.asset("img/diviser.png", width: 24, height: 24),
                ),

                ElevatedButton(
                  onPressed: () => calculate("^"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                  ),
                  child: Image.asset("img/caret.png", width: 24, height: 24),
                ),
              ],
            ),

            SizedBox(height: 30),

            Text(
              result,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: isError ? Colors.red : Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}