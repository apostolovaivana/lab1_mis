import 'package:flutter/material.dart';
import '../models/exam_model.dart';

class DetailsScreen extends StatelessWidget {
  final Exam exam;

  const DetailsScreen({super.key, required this.exam,});

  String getProfessor() {
    switch (exam.imePredmet) {
      case 'Вештачка интелигенција':
        return 'Др Андреа Кулаков';
      case 'Математика 2':
        return 'Др Весна Димитрова';
      case 'Напредни бази на податоци':
        return 'Др Вангел Ајановски';
      case 'Математика 3':
        return 'Др Верица Бакева';
      case 'Бази на податоци':
        return 'Др Горан Велинов';
      case 'Објектно-ориентирано програмирање':
        return 'Др Иван Чорбев';
      case 'Математика 1':
        return 'Др Александра Поповска Митровиќ';
      case 'Оперативни системи':
        return 'Др Сашо Граматиков';
      case 'Софтверски квалитет и тестирање':
        return 'Др Ѓорѓи Маџаров';
      case 'Мобилни информациски системи':
        return 'Др Ивица Димитровски';
      case 'Обработка на природни јазици':
        return 'Др Соња Гиеска';
      case 'Автономна роботика':
        return 'Др Петре Ламески';
      case 'Алгоритми и податочни структури':
        return 'Др Ана Мадевска Богданова';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    Duration remainingTime = exam.datum_vreme.difference(now);

    bool isPast = remainingTime.isNegative;
    bool isSoon = !isPast &&
        exam.datum_vreme.isBefore(now.add(const Duration(days: 15)));

    Color countdownColor = isSoon
        ? const Color(0xFFA66B00)
        : const Color(0xFF24577D);

    String countdownText;
    if (isPast) {
      countdownText = 'Испитот е поминат';
    } else {
      int days = remainingTime.inDays;
      int hours = remainingTime.inHours % 24;
      countdownText = '$days дена, $hours часа';
    }

    String startTime =
        '${exam.datum_vreme.hour.toString().padLeft(2, '0')}:${exam.datum_vreme.minute.toString().padLeft(2, '0')}';

    DateTime endDate = exam.datum_vreme.add(const Duration(hours: 2));

    String endTime =
        '${endDate.hour.toString().padLeft(2, '0')}:${endDate.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: const Color(0xFFBDD8E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A4174),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          exam.imePredmet,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0D5),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: const Color(0xFFE8C98F),
                  width: 1,
                ),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: Color(0xFFA66B00),
                    size: 32,
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Важно известување!',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF72501C),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'За полагање задолжително понесете индекс или лична карта.',
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.5,
                            color: Color(0xFF72501C),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: isPast
                    ? const Color(0xFFE5E9ED)
                    : const Color(0xFFD5E8F5),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isPast)
                    Text(
                      'Преостанато време до испитот',
                      style: TextStyle(
                        color: countdownColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  if (!isPast)
                    const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        isPast ? Icons.check_circle : Icons.alarm,
                        color: isPast
                            ? const Color(0xFF4E8EA2)
                            : countdownColor,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          countdownText,
                          style: TextStyle(
                            color: isPast
                                ? const Color(0xFF4E8EA2)
                                : countdownColor,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'Детали за испитот',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0A4174),
              ),
            ),

            const SizedBox(height: 14),
            _buildDetailRow(
              Icons.calendar_month,
              'Датум',
              '${exam.datum_vreme.day}.${exam.datum_vreme.month}.${exam.datum_vreme.year}',
            ),

            _buildDetailRow(
              Icons.access_time_filled,
              'Време',
              '$startTime - $endTime',
            ),

            _buildDetailRow(
              Icons.location_on,
              'Просторија',
              exam.prostorii.join(', '),
            ),

            _buildDetailRow(
              Icons.person,
              'Професор во Iknow',
              getProfessor(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String title, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F7FA),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color(0xFF0A4174),
            size: 23,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF49769F),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF0A4174),
                    fontWeight: FontWeight.bold,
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
