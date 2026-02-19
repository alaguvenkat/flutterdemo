import 'package:adv_basics/question_summary/question_number.dart';
import 'package:flutter/material.dart';

class QuestionSummary extends StatelessWidget {
  const QuestionSummary({required this.summaryData, super.key}); 
  
  final List<Map<String, Object>> summaryData;
  @override
  Widget build(BuildContext context) {
    
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children:  
            summaryData.map((data) {
              return QuestionNumber
              (
               
                questionNumber: ((data['question_index'] as int) + 1).toString(), 
                question: data['question'].toString(),
                correctAnswer: data['correct_answer'].toString(),
                userAnswer: data['user_answer'].toString(),
                isCorrectAnwer: data['user_answer'] == data['correct_answer']);
            }).toList(),          
        )
      ),
    );
  }

}

