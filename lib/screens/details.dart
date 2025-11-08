import 'package:flutter/material.dart';
import '../models/exam_model.dart';
import '../widgets/detail_data.dart';
import '../widgets/detail_time_left.dart';
import '../widgets/detail_title.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Exam exam = ModalRoute
        .of(context)!
        .settings
        .arguments as Exam;

    return Scaffold(
        body: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 60, 16, 24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Colors.green[600]!, Colors.green[300]!]),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                              Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          exam.subjectName,
                          style: const TextStyle(color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    // const SizedBox(height: 12),
                    Center(
                      child: Image.network(
                        'https://cdn-icons-png.flaticon.com/512/3330/3330317.png',
                        height: 100,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                  child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            DetailTitle(title: "Информации за испитот"),
                            const SizedBox(height: 16),


                            Card(
                              elevation: 3,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: const [
                                        Icon(Icons.info_outline,
                                            color: Colors.green,
                                            size: 22),
                                        SizedBox(width: 8),
                                        Text(
                                          "Основни податоци",
                                          style: TextStyle(fontSize: 18,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                    const Divider(height: 20, thickness: 1),
                                    DetailData(exam: exam),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),


                            Card(
                              elevation: 3,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)),
                              color: Colors.green[50],
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.green[200],
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      padding: const EdgeInsets.all(12),
                                      child: const Icon(Icons.timer, size: 30,
                                          color: Colors.white),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: DetailTimeLeft(exam: exam),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                  )
              )
            ]
        )
    );
  }
}

