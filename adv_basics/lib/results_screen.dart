import 'package:adv_basics/question_summary/question_summary.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultsScreen extends StatelessWidget{
  const ResultsScreen({required this.chosenAnswers, required this.resetQuiz, super.key});

final void Function() resetQuiz;
  final List<String> chosenAnswers;

  List<Map<String, Object>> getSummaryData(){
    final List<Map<String, Object>> summary = [];

    for(var i = 0; i < chosenAnswers.length; i++){
      summary.add(
        {
          'question_index': i, 
          'question': questions[i].text,
          'correct_answer': questions[i].answers[0],
          'user_answer': chosenAnswers[i]

        },
        );
    }
    return summary;
    
  }
  
  @override
  Widget build(BuildContext context) { 

    final summaryData = getSummaryData();
    final noOfTotalQuestions = questions.length;    
    final noOfCorrectQuestions = summaryData.where((data){
      return data['user_answer'] == data['correct_answer'] ;
    }).length;
    

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Text(
              'You answered $noOfCorrectQuestions out of $noOfTotalQuestions questions correctly!',
              style: GoogleFonts.lato( fontSize: 20, fontWeight:  FontWeight.bold, fontStyle: FontStyle.normal),
              textAlign: TextAlign.center,
              ),
            const SizedBox(height: 30),
            QuestionSummary(summaryData: summaryData),
            const SizedBox(height: 30),
            TextButton.icon(
  onPressed: () {
    resetQuiz();
  },
  icon: Icon(Icons.refresh, size: 20), // The icon
  label: Text("Restart Quiz!", style: TextStyle(fontSize: 20),),
style: TextButton.styleFrom(foregroundColor: Colors.green),             // The text
)
          ],
        ),
      ),
      );
  }

}