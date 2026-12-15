import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../widgets/info_card.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;

    final Duration difference = exam.dateTime.difference(DateTime.now());
    final bool isPast = difference.isNegative;
    final Color accent = isPast ? Colors.grey : Colors.green;

    final String date =
        '${exam.dateTime.day.toString().padLeft(2, '0')}.${exam.dateTime.month.toString().padLeft(2, '0')}.${exam.dateTime.year}';
    final String time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}';
    final String remaining = isPast
        ? 'Испитот е веќе одржан'
        : '${difference.inDays} дена, ${difference.inHours % 24} часа';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(exam.subject),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text(
                    isPast ? 'Статус' : 'Преостанува',
                    style: const TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  const SizedBox(height: 8),
                  Icon(
                    isPast ? Icons.check_circle : Icons.hourglass_bottom,
                    size: 40,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    remaining,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            InfoCard(
              icon: Icons.calendar_today,
              label: 'Датум',
              color: accent,
              child: Text(date, style: const TextStyle(fontSize: 20)),
            ),
            InfoCard(
              icon: Icons.access_time,
              label: 'Време',
              color: accent,
              child: Text(time, style: const TextStyle(fontSize: 20)),
            ),
            InfoCard(
              icon: Icons.meeting_room,
              label: 'Простории',
              color: accent,
              child: Text(
                exam.rooms.join(', '),
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
