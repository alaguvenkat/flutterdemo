import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget{
  
  // Constructor function
  const StartScreen(this.startQuiz, {super.key}); 
  
  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {  
    return Center(
      child:  Column(
        mainAxisSize: MainAxisSize.min,
        children: [
        Image.asset('assets/images/quiz-logo.png', width: 300, color: const Color.fromARGB(150, 245, 243, 243),),
        //Opacity( opacity: 0.1, child: Image.asset('assets/images/quiz-logo.png', width: 300,)), //Try to avoid opacity as it is performant intensive
        const SizedBox(height: 80), // To leave a space between controls
        const Text('Learn Flutter the fun way!', style: TextStyle(color: Colors.white, fontSize: 24),),
        const SizedBox(height: 40), // To leave a space between controls
        OutlinedButton.icon(
          onPressed: startQuiz, 
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Colors.amber[300]
        ), 
        icon: const Icon(Icons.arrow_right_alt, color: Colors.red), 
        label: const Text('Start Quiz', style: TextStyle(fontSize: 20),),)


      ],),
      );
  }
}