import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget{
  
  final String answerText;
  final void Function() onTab;

  const AnswerButton({super.key, required this.answerText, required this.onTab});

  @override
  Widget build(BuildContext context) {
    
    return  ElevatedButton(
      onPressed: onTab, 
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(0, 115, 175, 225),
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(40))
       
      ),
      child: Text(answerText, textAlign: TextAlign.center,));
  }}