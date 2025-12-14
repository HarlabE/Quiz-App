import 'package:flutter/material.dart';
import 'package:new_app/result%20Summary/questions_identifier.dart';
import 'package:google_fonts/google_fonts.dart';

class SummaryItem extends StatelessWidget {
  const SummaryItem(this.itemData, {super.key});
  final Map<String, Object> itemData;
  @override
  Widget build(BuildContext context) {
    bool isCorrect = itemData['user_answer'] == itemData['correct_answer'];
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuestionsIdentifier(
            questionNumber: itemData['question_index'] as int,
            isCorrect: isCorrect,
          ),
          SizedBox(width: 10),
          // Text(((data['question_index'] as int) + 1).toString()),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  itemData['question'] as String,
                  style: GoogleFonts.agbalumo(fontWeight: FontWeight.w500),
                ),
                Text(
                  itemData['correct_answer'] as String,
                  style: GoogleFonts.agbalumo(
                    color: const Color.fromARGB(255, 19, 57, 121),
                  ),
                ),
                Text(
                  itemData['user_answer'] as String,
                  style: GoogleFonts.agbalumo(color: Colors.redAccent),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
