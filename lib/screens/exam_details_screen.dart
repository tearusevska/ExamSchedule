import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    Duration difference = exam.dateTime.difference(now);

    String remainingTime;

    if (difference.isNegative) {
      remainingTime = 'Испитот е завршен';
    } else {
      int days = difference.inDays;
      int hours = difference.inHours % 24;

      remainingTime = '$days дена, $hours часа';
    }

    String date =
        '${exam.dateTime.day.toString().padLeft(2, '0')}.'
        '${exam.dateTime.month.toString().padLeft(2, '0')}.'
        '${exam.dateTime.year}';

    String time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
        '${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.subject,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Датум'),
              subtitle: Text(date),
            ),

            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Време'),
              subtitle: Text(time),
            ),

            ListTile(
              leading: const Icon(Icons.room),
              title: const Text('Простории'),
              subtitle: Text(exam.rooms.join(', ')),
            ),

            const SizedBox(height: 30),

            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    const Icon(
                      Icons.hourglass_bottom,
                      color: Colors.blue,
                      size: 30,
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Преостанато време',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            remainingTime,
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
