import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  String getRemainingTime() {
    final difference = exam.dateTime.difference(DateTime.now());

    if (difference.isNegative) {
      return 'Испитот е веќе поминат';
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return '$days дена, $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    const burgundy = Color(0xFF702C42);
    const terracotta = Color(0xFFB94F35);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF0E6),
      appBar: AppBar(
        title: const Text('Детали за испитот'),
        backgroundColor: burgundy,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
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
                    'ИСПИТ',
                    style: TextStyle(
                      color: Color(0xFFE9A6A0),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    exam.subjectName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_month_rounded,
                        color: Color(0xFFE9A6A0),
                        size: 19,
                      ),
                      const SizedBox(width: 9),
                      Text(
                        '${exam.dateTime.day.toString().padLeft(2, '0')}.'
                            '${exam.dateTime.month.toString().padLeft(2, '0')}.'
                            '${exam.dateTime.year}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time_rounded,
                        color: Color(0xFFE9A6A0),
                        size: 19,
                      ),
                      const SizedBox(width: 9),
                      Text(
                        '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
                            '${exam.dateTime.minute.toString().padLeft(2, '0')}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 27),

            const Text(
              'Простории за испитот',
              style: TextStyle(
                color: burgundy,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Провери во која просторија полагаш.',
              style: TextStyle(
                color: Color(0xFF927C78),
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 13),

            ...exam.rooms.map((room) {
              final bool isAssigned = room == exam.assignedRoom;

              return Container(
                margin: const EdgeInsets.only(bottom: 11),
                decoration: BoxDecoration(
                  color: isAssigned
                      ? const Color(0xFFE9A6A0)
                      : const Color(0xFFFFFAF6),
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(
                    color: isAssigned
                        ? burgundy.withValues(alpha: 0.35)
                        : const Color(0xFFEADAD4),
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 17,
                    vertical: 5,
                  ),
                  leading: Icon(
                    isAssigned
                        ? Icons.check_circle_rounded
                        : Icons.location_on_outlined,
                    color: burgundy,
                    size: 25,
                  ),
                  title: Text(
                    room,
                    style: const TextStyle(
                      color: burgundy,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: isAssigned
                      ? const Text(
                    'Твоја просторија',
                    style: TextStyle(
                      color: Color(0xFF702C42),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  )
                      : null,
                  trailing: isAssigned
                      ? const Icon(
                    Icons.verified_rounded,
                    color: burgundy,
                  )
                      : null,
                ),
              );
            }),

            const SizedBox(height: 22),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(23),
              decoration: BoxDecoration(
                color: terracotta,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.hourglass_bottom_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Преостанато време до испитот',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    getRemainingTime(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
