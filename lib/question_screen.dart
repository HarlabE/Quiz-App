import 'package:flutter/material.dart';
import 'package:new_app/answer_button.dart';
import 'package:new_app/data/question.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen( {super.key, required this.onSelectAnswer});

  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int currentQuestionIndex = 0;
  @override
  Widget build(BuildContext context) {
    var currentQuestion = questions[currentQuestionIndex];

    void answerQuestion(String answer) {
      widget.onSelectAnswer(answer);
      setState(() {
        currentQuestionIndex++;
      });
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(currentQuestion.question, textAlign: TextAlign.center),
          SizedBox(height: 30),
          ...currentQuestion.getShuffledAnswers().map((answer) {
            return Container(
              margin: EdgeInsets.only(bottom: 10),
              child: AnswerButton(
                btnText: answer,
                onTap: () {
                  answerQuestion(answer);
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
