
import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../models/exam_data.dart';
import '../widgets/exam_card.dart';
import 'exam_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Exam> sortedExams = List.from(exams);

    sortedExams.sort((a, b) {
      return a.dateTime.compareTo(b.dateTime);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 231056'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                Exam exam = sortedExams[index];

                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return ExamDetailsScreen(exam: exam);
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Center(
              child: Chip(
                avatar: const Icon(Icons.event_note),
                label: Text(
                  'Вкупно испити: ${sortedExams.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
