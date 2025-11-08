import 'package:flutter/material.dart';
import 'package:lab1/screens/details.dart';
import 'package:lab1/screens/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exam Scheduler',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        textTheme: ThemeData.light().textTheme.apply(fontFamily: 'Roboto'),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const HomePage(title: 'Распоред финки'),
        "/details": (context) => DetailsPage(),
      },
    );
  }
}
