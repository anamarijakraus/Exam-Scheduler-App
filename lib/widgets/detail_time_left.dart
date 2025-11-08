import 'package:flutter/material.dart';
import '../models/exam_model.dart';
import 'package:intl/intl.dart';


class DetailTimeLeft extends StatelessWidget {
  final Exam exam;

  const DetailTimeLeft({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd.MM.yyyy HH:mm').format(exam.dateTime);
    final now = DateTime.now();
    final difference = exam.dateTime.difference(now);
    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return Text(
      difference.isNegative
          ? "Испитот беше одржан на $formattedDate."
          : "Преостанато време:"
          "                                  "
          "$days дена, $hours часа",
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
    );
  }
}
