import 'package:flutter/material.dart';
import '../models/exam_model.dart';
import '../widgets/exam_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final List<Exam> _exams;

  @override
  void initState() {
    super.initState();
    _constExams();
  }

  void _constExams() {
    final exams = [
      Exam(subjectName: "Мобилни инфо системи", dateTime: DateTime(2025, 12, 22, 18, 0), laboratories: ["АМФ МФ"]),
      Exam(subjectName: "Веб програмирање", dateTime: DateTime(2025, 5, 10, 9, 0), laboratories: ["Lab 215"]),
      Exam(subjectName: "Напредно програмирање", dateTime: DateTime(2025, 4, 5, 13, 30), laboratories: ["Lab 2"]),
      Exam(subjectName: "Програмирање видео игри", dateTime: DateTime(2025, 11, 18, 12, 0), laboratories: ["Б 3.1", "Б 3.3"]),
      Exam(subjectName: "Вештачка интелегенција", dateTime: DateTime(2025, 6, 30, 9, 0), laboratories: ["Lab 13"]),
      Exam(subjectName: "Машинско учење", dateTime: DateTime(2025, 6, 25, 14, 0), laboratories: ["Lab 4"]),
      Exam(subjectName: "Вовед во наука за податоци", dateTime: DateTime(2025, 5, 28, 11, 0), laboratories: ["Lab 200AB"]),
      Exam(subjectName: "Оперативни системи", dateTime: DateTime(2025, 6, 5, 10, 0), laboratories: ["Lab 6"]),
      Exam(subjectName: "Менаџмент на системи", dateTime: DateTime(2025, 11, 18, 9, 0), laboratories: ["АМФ ФИНКИ Г", "АМФ ФИНКИ МАЛ"]),
      Exam(subjectName: "Дизајн на софтвер", dateTime: DateTime(2026, 7, 22, 13, 0), laboratories: ["Lab 135"]),
    ];

        exams.sort((b, a) => a.dateTime.compareTo(b.dateTime));

    setState(() {
      _exams = exams;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Распоред за испити - 226135"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ExamList(exams: _exams),
      ),
      bottomNavigationBar: Container(
        color: Colors.green[100],
        child: Text(
          "Вкупно испити: ${_exams.length}",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}