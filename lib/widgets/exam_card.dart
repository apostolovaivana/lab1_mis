import 'package:flutter/material.dart';
import '../models/exam_model.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final bool isPast;
  final bool isSoon;

  const ExamCard({
    super.key,
    required this.exam,
    required this.isPast,
    required this.isSoon,
  });

  @override
  Widget build(BuildContext context) {
    Color cardColor;
    Color textColor;
    Color statusColor;
    String status;

    if (isPast) {
      cardColor = const Color(0xFFE5E9ED);
      textColor = const Color(0xFF354656);
      statusColor = Colors.red;
      status = 'Поминат';
    } else if (isSoon) {
      cardColor = const Color(0xFFD5E8F5);
      textColor = const Color(0xFF24577D);
      statusColor = const Color(0xFFA66B00);
      status = 'Наскоро';
    } else {
      cardColor = const Color(0xFF174D78);
      textColor = Colors.white;
      statusColor = const Color(0xFFBDE0FE);
      status = 'Идни испити';
    }

    return Card(
      color: cardColor,
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.menu_book, color: textColor, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    exam.imePredmet,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.calendar_month, color: textColor, size: 20),
                const SizedBox(width: 10),
                Text(
                  '${exam.datum_vreme.day}.${exam.datum_vreme.month}.${exam.datum_vreme.year}',
                  style: TextStyle(color: textColor, fontSize: 14),
                ),
              ],
            ),

            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.access_time_filled, color: textColor, size: 20),
                const SizedBox(width: 10),
                Text(
                  '${exam.datum_vreme.hour.toString().padLeft(2, '0')}:${exam.datum_vreme.minute.toString().padLeft(2, '0')}',
                  style: TextStyle(color: textColor, fontSize: 14),
                ),
              ],
            ),

            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.location_on, color: textColor, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    exam.prostorii.join(', '),
                    style: TextStyle(color: textColor, fontSize: 14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
