import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:new_calculator1/calculator_button.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home';
  @override
  State<StatefulWidget> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen>{
  String resText = '';
  String hitText = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff000000),
      // appBar: AppBar(
      //   title: Text('Calculator', style: TextStyle(fontSize: 25),),
      //   centerTitle: true,
      // ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(hitText,
                    style: TextStyle(color: Colors.grey, fontSize: 30),),
                  Text(resText,
                    style: TextStyle(fontSize: 70,color: Colors.white),),
                ],
              )),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CalculatorButton(text: 'AC', onClick: clear,  colorButton: Color(0xFF5C5C5F),),
                CalculatorButton(text: '%', onClick: onOperatorClick,  colorButton: Color(0xFF5C5C5F),),
                CalculatorButton(text: '⌫', onClick: backSpace,  colorButton: Color(0xFF5C5C5F)),
                CalculatorButton(text: '/', onClick: onOperatorClick,  colorButton: Color(0xFFFD9E0A),),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CalculatorButton(text: '7', onClick: onDigitClick,  colorButton: Color(0xFF2A2A2C),),
                CalculatorButton(text: '8', onClick: onDigitClick,  colorButton: Color(0xFF2A2A2C),),
                CalculatorButton(text: '9', onClick: onDigitClick,  colorButton: Color(0xFF2A2A2C),),
                CalculatorButton(text: '*', onClick: onOperatorClick,  colorButton:Color(0xFFFD9E0A),),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CalculatorButton(text: '4', onClick: onDigitClick, colorButton: Color(0xFF2A2A2C)),
                CalculatorButton(text: '5', onClick: onDigitClick, colorButton: Color(0xFF2A2A2C)),
                CalculatorButton(text: '6', onClick: onDigitClick, colorButton: Color(0xFF2A2A2C)),
                CalculatorButton(text: '-', onClick: onOperatorClick, colorButton: Color(0xFFFD9E0A),),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CalculatorButton(text: '1', onClick: onDigitClick, colorButton: Color(0xFF2A2A2C)),
                CalculatorButton(text: '2', onClick: onDigitClick, colorButton: Color(0xFF2A2A2C)),
                CalculatorButton(text: '3', onClick: onDigitClick, colorButton: Color(0xFF2A2A2C)),
                CalculatorButton(text: '+', onClick: onOperatorClick, colorButton: Color(0xFFFD9E0A)),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 2,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CalculatorButton(text: '0', onClick: onDigitClick, colorButton: Color(0xFF2A2A2C),),
                    ],
                  ),
                ),
                CalculatorButton(text: '.', onClick: onDigitClick, colorButton: Color(0xFF2A2A2C)),
                CalculatorButton(text: '=', onClick: onEqualClick, colorButton: Color(0xFFFD9E0A),),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void onDigitClick(String text){
    resText += text;
    setState(() {

    });
  }

   void backSpace(String text) {
     if (resText.isNotEmpty) {
       resText = resText.substring(0, resText.length - 1);  /// ?
     }
     setState(() {

     });
  }

  void clear(String text){
    resText = '';
    hitText = '';
    setState(() {

    });
  }

  String lhs = '';
  String operator = '';
  void onOperatorClick(String clickedOperator){
    if(operator.isEmpty){
      lhs = resText;
      hitText = lhs;
      hitText += clickedOperator;
      operator = clickedOperator;
      resText = '';
    }else{
      String rhs = resText;
      hitText += rhs;
      lhs = calculate(lhs, rhs, operator);
      hitText = lhs;
      operator = clickedOperator;
      resText = '';
    }
    setState(() {

    });
  }

  void onEqualClick(String onEqualClick){
    String rhs = resText;
    hitText = rhs;
    resText = calculate(lhs, rhs, operator);
    hitText = resText;
    lhs = '';
    operator = '';
    setState(() {

    });
  }


   String calculate(String lhs, String rhs, String operator) {
    double num1 = double.parse(lhs);
    double num2 = double.parse(rhs);
    double res = 0.0;
    if(operator == '+'){
      res = num1 + num2;
    }else if(operator == '-'){
      res = num1 - num2;
    }else if(operator == '*'){
      res = num1 * num2;
    }else if(operator == '/'){
      res = num1 / num2;
    }else if(operator == '%'){
      res = num1 % num2;
    }
    return res.toString() ;
  }
}

