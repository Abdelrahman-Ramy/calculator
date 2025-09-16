import 'dart:ui';

import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  String text;
  Function onClick;
  Color colorButton;
  bool isBack = true;
  CalculatorButton({required this.text, required this.onClick, required this.colorButton, this.isBack = true});

  @override
  Widget build(BuildContext context) {
    return  Expanded(
        child: Padding(
          padding: EdgeInsets.all(2.5),
          child: ElevatedButton(

            style: ElevatedButton.styleFrom(
              backgroundColor: colorButton,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(35)),
            ),
            onPressed: (){
              onClick(text);
            },
            child: isBack? 
            Text(text,style: TextStyle(fontSize: 35),):
            Icon(Icons.backspace_outlined, size: 34,),
          ),
        ));
  }
}
