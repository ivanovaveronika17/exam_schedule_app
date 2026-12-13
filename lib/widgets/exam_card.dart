
import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.dateTime.isBefore(DateTime.now());

    const burgundy = Color(0xFF702C42);
    const terracotta = Color(0xFFB94F35);

    return Card(
      color: isPast
          ? const Color(0xFFF0E5E3)
          : const Color(0xFFFFFAF6),
      elevation: 2,
      shadowColor: burgundy.withValues(alpha: 0.10),
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(19),
        side: BorderSide(
          color: isPast
              ? const Color(0xFFD8C4C3)
              : const Color(0xFFE9A6A0).withValues(alpha: 0.6),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(19),
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: burgundy,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isPast
                          ? const Color(0xFFE1D3D1)
                          : const Color(0xFFF3D9D3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isPast ? 'Поминат' : 'Претстои',
                      style: TextStyle(
                        color: isPast ? Colors.brown : terracotta,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  const Icon(
                    Icons.calendar_month_rounded,
                    size: 19,
                    color: terracotta,
                  ),
                  const SizedBox(width: 9),
                  Text(
                    '${exam.dateTime.day.toString().padLeft(2, '0')}.'
                        '${exam.dateTime.month.toString().padLeft(2, '0')}.'
                        '${exam.dateTime.year}',
                    style: const TextStyle(
                      color: Color(0xFF594A48),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 18),
                  const Icon(
                    Icons.access_time_rounded,
                    size: 19,
                    color: terracotta,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
                        '${exam.dateTime.minute.toString().padLeft(2, '0')}',
                    style: const TextStyle(
                      color: Color(0xFF594A48),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 13),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    size: 19,
                    color: terracotta,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      exam.rooms.join(', '),
                      style: const TextStyle(
                        color: Color(0xFF594A48),
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 13),

              const Divider(
                color: Color(0xFFEADAD4),
                height: 1,
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    'Детали за испитот',
                    style: TextStyle(
                      color: burgundy,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: burgundy,
                    size: 16,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
