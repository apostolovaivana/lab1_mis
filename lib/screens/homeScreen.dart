import 'package:flutter/material.dart';
import '../widgets/exam_grid.dart';
import '../models/exams.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFBDD8E9),
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: const Color(0xFF0A4174),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Распоред за испити - 231076',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Зимска испитна сесија',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF7BBDE8),
              ),
            ),
            Text(
              '2026/2027',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF7BBDE8),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const Expanded(
            child: ExamGrid(),
          ),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0A4174),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.school,
                  color: Colors.white,
                  size: 22,
                ),
                const SizedBox(width: 10),
                Text(
                  'Вкупно испити: ${exams.length}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
