import 'package:flutter/widgets.dart';

class AnswerReview extends StatelessWidget{
  const AnswerReview({required this.question,
  required this.correctAnswer,
  required this.userAnswer,
  required this.isCorrectAnwer, super.key});

 final String question;
 final String userAnswer;
 final String correctAnswer;
 final bool isCorrectAnwer;
  
  @override
  Widget build(BuildContext context) {
    
    return Column(
  mainAxisAlignment: MainAxisAlignment.start,
  crossAxisAlignment: CrossAxisAlignment.start,

    children: [
        Column(
          children:
          [
            Text(question),
            Text(userAnswer),
            Text(correctAnswer)
          ],     
        ),
    ],
  );
  }

}