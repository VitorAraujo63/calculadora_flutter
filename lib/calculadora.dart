import 'package:flutter/material.dart';

class Calculadora extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _CalculadoraState();
  }
}

class _CalculadoraState extends State<Calculadora> {
  String _resultado = "Resultado";

  var _numero1Controller = TextEditingController();
  var _numero2Controller = TextEditingController();

  void _somar() {
    double num1 = double.tryParse(_numero1Controller.text) ?? 0.0;
    double num2 = double.tryParse(_numero2Controller.text) ?? 0.0;

    setState(() {
      _resultado = "Resultado: " + (num1 + num2).toStringAsFixed(2);
    });
  }

  void _subtrair() {
    double num1 = double.tryParse(_numero1Controller.text) ?? 0.0;
    double num2 = double.tryParse(_numero2Controller.text) ?? 0.0;

    setState(() {
      _resultado = "Resultado: " + (num1 - num2).toStringAsFixed(2);
    });
  }

  void _multiplicacao() {
    double num1 = double.tryParse(_numero1Controller.text) ?? 0.0;
    double num2 = double.tryParse(_numero2Controller.text) ?? 0.0;

    setState(() {
      _resultado = "Resultado: " + (num1 * num2).toStringAsFixed(2);
    });
  }

  void _divisao() {
    double num1 = double.tryParse(_numero1Controller.text) ?? 0.0;
    double num2 = double.tryParse(_numero2Controller.text) ?? 0.0;

    if(num2 == 0)
    {
      setState(() {
      _resultado = "Não existe divisão por zero";
    });
    } else {
      setState(() {
      _resultado = "Resultado: " + (num1 / num2).toStringAsFixed(2);
    });
    }
    
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              width: 160,
              child: TextField(
                keyboardType: TextInputType.number,
                controller: _numero1Controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Número 1",
                ),
              ),
            ),
            SizedBox(
              width: 160,
              child: TextField(
                keyboardType: TextInputType.number,
                controller: _numero2Controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Número 2",
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                _somar();
              },
              child: Text("+", style: TextStyle(fontSize: 20)),
            ),
            ElevatedButton(
              onPressed: () {
                _subtrair();
              },
              child: Text("-", style: TextStyle(fontSize: 20)),
            ),
            ElevatedButton(
              onPressed: () {
                _multiplicacao();
              },
              child: Text("✕", style: TextStyle(fontSize: 20)),
            ),
            ElevatedButton(
              onPressed: () {
                _divisao();
              },
              child: Text("÷", style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
        SizedBox(height: 90),
        Text(
          _resultado,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
