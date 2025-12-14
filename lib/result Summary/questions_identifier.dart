import 'package:flutter/material.dart';

class QuestionsIdentifier extends StatelessWidget {
  const QuestionsIdentifier({
    required this.questionNumber,
    required this.isCorrect,
    super.key,
  });

  final int questionNumber;
  final bool isCorrect;

  @override
  Widget build(BuildContext context) {
    final questionIndex = questionNumber + 1;
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isCorrect ? Colors.green : Colors.red,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        questionIndex.toString(),
        style: TextStyle(color: Colors.white
        ),
      ),
    );
  }
}
