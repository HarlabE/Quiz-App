import 'package:flutter/material.dart';
import 'package:new_app/data/question.dart';
import 'package:new_app/result%20Summary/result_summary.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.userAnswers,
    required this.restartQuiz,
  });

  final List<String> userAnswers;
  final void Function() restartQuiz;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < userAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].question,
        'correct_answer': questions[i].answers[0],
        'user_answer': userAnswers[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final int numTotalQuestion = questions.length;
    final int numCorrectQuestion = summaryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(20),

        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'You answered $numCorrectQuestion questions correctly out of $numTotalQuestion',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, ),
              ),
              SizedBox(height: 20),

              ResultSummary(summaryData),
              SizedBox(height: 20),
              TextButton.icon(
                onPressed: restartQuiz,
                label: Text('Restart'),
                icon: Icon(Icons.restart_alt),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
