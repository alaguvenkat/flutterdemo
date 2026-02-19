
import 'package:flutter/material.dart';

class QuestionNumber extends StatelessWidget{
  const QuestionNumber(
  { 
  required this.questionNumber, 
  required this.question,
  required this.correctAnswer,
  required this.userAnswer,
  required this.isCorrectAnwer, super.key});
 
 
 final String question;
 final String userAnswer;
 final String correctAnswer;
 final String questionNumber;
 final bool isCorrectAnwer;
  
  @override
  Widget build(BuildContext context) {
    

return Row(
  
  crossAxisAlignment: CrossAxisAlignment.start,  
    children: [
      
      Padding(
        padding: const EdgeInsets.only(bottom: 60.0, right: 15.0, top: 8),
        
        child: CircleAvatar(          
          radius: 15, // Half the diameter
          backgroundColor: isCorrectAnwer ? Colors.green : Colors.red,
          child: Text(
             questionNumber,
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      SizedBox(
        width: 250,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           //AnswerReview(question: question, correctAnswer: correctAnswer, userAnswer: userAnswer,isCorrectAnwer: isCorrectAnwer,)
              Text(question),
              SizedBox(height: 8),
              Text(
                userAnswer,
                style: isCorrectAnwer ? TextStyle(color: Colors.green) : TextStyle(color: Colors.red),
              ),
              SizedBox(height: 5),
              Text(correctAnswer,
              style: TextStyle(color: Colors.green)),
              SizedBox(height: 20),
          ],
        ),
      )
    ],
  );

    
  }
}