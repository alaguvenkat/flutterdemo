import 'package:adv_basics/data/questions.dart';
import 'package:adv_basics/questions_screen.dart';
import 'package:adv_basics/start_screen.dart';
import 'package:adv_basics/results_screen.dart';
import 'package:flutter/material.dart';

class Quiz extends StatefulWidget{
  const Quiz({super.key}); 
  
  @override
  State<StatefulWidget> createState() {
  return  _QuizState();
  }
}

class _QuizState extends State<Quiz>{
  //Widget? activeScreen;

// @override
//   void initState() {
//     activeScreen = StartScreen(switchScreen);
//     super.initState();
//   }

  // void switchScreen(){
  //   setState(() {
  //     activeScreen = const QuestionsScreen();
  //   });
  // }

  var activeScreen = 'start-screen';
  List<String> selectedAnswers = [];

  void switchScreen(){
   setState(() {
     activeScreen = 'questions-screen';
   });
  }

  void resetQuiz(){
   setState(() {
    selectedAnswers = [];
     activeScreen = 'questions-screen';
   });
  }

  void chooseAnswer(String selectedAnswer){
    selectedAnswers.add(selectedAnswer);

    if(selectedAnswers.length == questions.length){
        setState(() {
     
     activeScreen = 'results-screen';
     
   });
    }
  }

  @override
  Widget build(BuildContext context) {

   Widget screenWidget = StartScreen(switchScreen);

   if(activeScreen == 'questions-screen'){
    screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer);    
  }

  if(activeScreen == 'results-screen'){
    screenWidget = ResultsScreen(chosenAnswers: selectedAnswers, resetQuiz: resetQuiz);
  }
    return MaterialApp(    
      home: Scaffold(
       body: Container(        
        decoration: BoxDecoration(gradient: LinearGradient(colors: [
          const Color.fromARGB(255, 158, 226, 203),
          const Color.fromARGB(255, 205, 235, 225)
        ], 
        begin: Alignment.topLeft,
        end: Alignment.bottomRight
        )),
        child: screenWidget,
        
        ),
      ),
    );   
  }
}