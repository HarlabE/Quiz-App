import 'package:flutter/material.dart';
import 'package:new_app/data/question.dart';
import 'package:new_app/homepage.dart';
import 'package:new_app/question_screen.dart';
import 'package:new_app/result_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _Quiz();
  }
}

class _Quiz extends State<Quiz> {
  List<String> selectedAnswer = [];
  String activeScreen = "Homepage";

  void startQuiz() {
    setState(() {
      activeScreen = "question_screen";
    });
  }

  void chosenAnswer(String answer) {
    selectedAnswer.add(answer);
    if (selectedAnswer.length == questions.length) {
      setState(() {
        activeScreen = "result_screen";
      });
    }
  }

  void restartQuiz() {
    setState(() {
      activeScreen = "Homepage";
      selectedAnswer = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = Homepage(startQuiz: startQuiz);

    if (activeScreen == "question_screen") {
      screenWidget = QuestionScreen(onSelectAnswer: chosenAnswer);
    }

    if (activeScreen == "result_screen") {
      screenWidget = ResultScreen(
        userAnswers: selectedAnswer,
        restartQuiz: restartQuiz,
      );
    }
    return MaterialApp(
      home: Scaffold(
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 47, 255, 203),
                const Color.fromARGB(255, 28, 244, 255),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}
