import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key, required this.startQuiz});

  final void Function() startQuiz;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/images/47618.jpg', width: 200, height: 200),
        SizedBox(height: 20),
        Text('Welcome to Tech Trivia'),
        SizedBox(height: 20),
        OutlinedButton(onPressed: startQuiz, child: Text("Start Quiz")),
      ],
    );
  }
}
