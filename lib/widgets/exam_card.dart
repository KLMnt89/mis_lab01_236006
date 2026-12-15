import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({super.key, required this.exam});

  final Exam exam;

  bool get isPast => exam.dateTime.isBefore(DateTime.now());

  String get dateText {
    final d = exam.dateTime;
    return '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';
  }

  String get timeText {
    final d = exam.dateTime;
    return '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final Color accent = isPast ? Colors.grey : Colors.green;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/details", arguments: exam);
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 6),
        color: isPast ? Colors.grey.shade200 : Colors.green.shade50,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: accent, width: 3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subject,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: accent,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Text(dateText),
                  const SizedBox(width: 16),
                  Icon(Icons.access_time, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Text(timeText),
                ],
              ),
              const Divider(),
              Row(
                children: [
                  Icon(Icons.meeting_room, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Expanded(child: Text(exam.rooms.join(', '))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
