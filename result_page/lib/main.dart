import 'package:flutter/material.dart';
import 'package:result_page/view/pages/result.dart';

void main() {
  runApp(const MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ResultPage(
        score: 100,
        total: 20,
        correct: 13,
        wrong: 7,
      ),
    );
  }
}
