import 'package:flutter/material.dart';
import 'package:new_app/result%20Summary/questions_identifier.dart';
import 'package:new_app/result%20Summary/summary_item.dart';

class ResultSummary extends StatelessWidget {
  const ResultSummary(this.summaryData, {super.key});

  final List<Map<String, Object>> summaryData;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: summaryData.map((data) {
        return SummaryItem(data);
      }).toList(),
    );
  }
}
