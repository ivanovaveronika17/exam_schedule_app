
import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exams = [
      Exam(
        subjectName: 'Веб програмирање',
        dateTime: DateTime(2027, 1, 25, 12, 0),
        rooms: ['Лабораторија 138'],
        assignedRoom: 'Лабораторија 138',
      ),
      Exam(
        subjectName: 'Интегрирани системи',
        dateTime: DateTime(2026, 12, 5, 9, 0),
        rooms: ['Лабораторија 1'],
        assignedRoom: 'Лабораторија 1',
      ),
      Exam(
        subjectName: 'Математика 3',
        dateTime: DateTime(2027, 1, 20, 9, 0),
        rooms: ['Амфитеатар ФИНКИ'],
        assignedRoom: 'Амфитеатар ФИНКИ',
      ),
      Exam(
        subjectName: 'Оперативни системи',
        dateTime: DateTime(2027, 1, 22, 10, 0),
        rooms: ['Лабораторија 215'],
        assignedRoom: 'Лабораторија 215',
      ),
      Exam(
        subjectName: 'Напредни бази на податоци',
        dateTime: DateTime(2027, 2, 2, 10, 0),
        rooms: ['Лабораторија 13', 'Лабораторија 14'],
        assignedRoom: 'Лабораторија 13',
      ),
      Exam(
        subjectName: 'Вештачка интелигенција',
        dateTime: DateTime(2027, 2, 5, 11, 0),
        rooms: ['Амфитеатар МФ'],
        assignedRoom: 'Амфитеатар МФ',
      ),
      Exam(
        subjectName: 'Мобилни информациски системи',
        dateTime: DateTime(2027, 1, 28, 9, 30),
        rooms: ['Амфитеатар ФИНКИ'],
        assignedRoom: 'Амфитеатар ФИНКИ',
      ),
      Exam(
        subjectName: 'Софтверски квалитет',
        dateTime: DateTime(2027, 2, 8, 9, 0),
        rooms: ['Лабораторија 14'],
        assignedRoom: 'Лабораторија 14',
      ),
      Exam(
        subjectName: 'Програмирање на видео игри',
        dateTime: DateTime(2027, 2, 10, 13, 0),
        rooms: ['Лабораторија 200аб'],
        assignedRoom: 'Лабораторија 200аб',
      ),
      Exam(
        subjectName: 'Напредно програмирање',
        dateTime: DateTime(2027, 1, 18, 12, 0),
        rooms: ['Амфитеатар ФИНКИ'],
        assignedRoom: 'Амфитеатар ФИНКИ',
      ),
    ];

    final sortedExams = [...exams];

    sortedExams.sort(
          (a, b) => a.dateTime.compareTo(b.dateTime),
    );

    final upcomingExams = sortedExams
        .where((exam) => exam.dateTime.isAfter(DateTime.now()))
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF0E6),
      appBar: AppBar(
        title: const Text('Распоред за испити'),
        backgroundColor: const Color(0xFF702C42),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF702C42),
                  Color(0xFF963F4D),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'МОЈОТ СТУДЕНТСКИ РАСПОРЕД',
                  style: TextStyle(
                    color: Color(0xFFE9A6A0),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.3,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Подготви се\nза испитите.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    height: 1.2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    const Icon(
                      Icons.school_outlined,
                      color: Color(0xFFE9A6A0),
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Индекс: 231073',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Expanded(
                child: _SummaryCard(
                  title: 'Вкупно испити',
                  value: '${exams.length}',
                  icon: Icons.menu_book_rounded,
                  color: const Color(0xFFB94F35),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _SummaryCard(
                  title: 'Претстојни',
                  value: '$upcomingExams',
                  icon: Icons.event_available_rounded,
                  color: const Color(0xFF702C42),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          const Text(
            'Твојот распоред',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Color(0xFF702C42),
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'Сите испити подредени по датум',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF927C78),
            ),
          ),

          const SizedBox(height: 15),

          ...sortedExams.map(
                (exam) => ExamCard(
              exam: exam,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExamDetailScreen(
                      exam: exam,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 17,
          horizontal: 20,
        ),
        color: const Color(0xFF702C42),
        child: Text(
          'РАСПОРЕД ЗА ИСПИТИ  •  ${exams.length} ИСПИТИ',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF6),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE9A6A0).withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 23),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF927C78),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
