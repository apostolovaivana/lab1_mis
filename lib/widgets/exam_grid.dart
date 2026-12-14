import 'package:flutter/material.dart';
import '../models/exams.dart';
import '../screens/detailsScreen.dart';
import 'exam_card.dart';

class ExamGrid extends StatelessWidget {
  const ExamGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: exams.length,
      itemBuilder: (context, index) {
        DateTime now = DateTime.now();

        bool isPast = exams[index].datum_vreme.isBefore(now);
        bool isSoon = !isPast &&
            exams[index].datum_vreme.isBefore(
              now.add(const Duration(days: 15)),
            );

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailsScreen(
                  exam: exams[index],
                ),
              ),
            );
          },
          child: ExamCard(
            exam: exams[index],
            isPast: isPast,
            isSoon: isSoon,
          ),
        );
      },
    );
  }
}
