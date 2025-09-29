import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(CalculatorApp ());
}
class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});
  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}
class _CalculatorAppState extends State<CalculatorApp> {
  String display ="";
  String operator="";
  double num1=0;
  double num2 =0;
  void buttonPressed(String value){
    setState(() {
      if (value == "AC") {
        display = "";
        num1 = 0;
        num2 = 0;
        operator = "";
      } else if (value == "C") {
        if (display.isNotEmpty) {
          display = display.substring(0, display.length - 1);
        }
      } else if (value == "+" || value == "-" || value == "*" || value == "/") {
        if (display.isNotEmpty) {
          num1 = double.tryParse(display) ?? 0;
          operator = value;
          display = "";
        }
      } else if (value == "=") {
        if (display.isNotEmpty && operator.isNotEmpty) {
          num2 = double.tryParse(display) ?? 0;
          double result = 0;
          switch (operator) {
            case "+":
              result = num1 + num2;
              break;
            case "-":
              result = num1 - num2;
              break;
            case "*":
              result = num1 * num2;
              break;
            case "/":
              result = num2 != 0 ? num1 / num2 : 0;
              break;
          }
          display = result.toString();
          operator = "";
        }
      } else {
        display += value;
      }
    });
  }
  Widget buildButton(String value){
    return Expanded(child: Container(margin: EdgeInsets.all(10),
    child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white70,
    padding: EdgeInsets.all(15),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        onPressed: (){buttonPressed(value);},
        child: Text(value,style: TextStyle(fontSize: 30),))));
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Center(child: Text('Calculator',),),),
      body: Column(children: [
        Expanded(child: Container(padding: EdgeInsets.all(10),
        alignment: Alignment.bottomRight,
        child: Text(display,style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold,color: Colors.black),),),),
        Row(children: [buildButton("AC"),buildButton("%"),buildButton("C"),
          buildButton("/"),],),
        Row(children: [buildButton("7"),buildButton("8"),buildButton("9"),
          buildButton("+"),],),
        Row(children: [buildButton("4"),buildButton("5"),buildButton("6"),
          buildButton("-"),],),
        Row(children: [buildButton("1"),buildButton("2"),buildButton("3"),
          buildButton("*"),],),
        Row(children: [buildButton("00"),buildButton("0"),buildButton("\."),
          buildButton("="),],),
      ],),
    ),);
  }

}
