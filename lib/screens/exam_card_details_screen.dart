import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';
import '../utils/formatter.dart';

class ExamCardDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamCardDetailsScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final diff = exam.date.difference(DateTime.now());
    final remaining = diff.isNegative ? 'Испитот е завршен' : 'Испитот ќе се одржи за ${diff.inDays} дена, ${diff.inHours % 24} часа';

    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испитот'), backgroundColor: colors.primaryContainer),
      body: Padding(padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.school, size: 48),
                  const SizedBox(height: 16),
                  Text(exam.subjectName, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
                ],
              ),
            ),
            const SizedBox(height: 12),
            cl_detail(const Icon(Icons.calendar_today), 'Датум', formatDate(exam.date)),
            cl_detail(const Icon(Icons.access_time), 'Време', formatTime(exam.date)),
            cl_detail(const Icon(Icons.meeting_room), 'Лаборатории', exam.labs.join(', ')),
            cl_detail(const Icon(Icons.timer), 'Останато време', remaining),
        ]))
    );
  }

  Widget cl_detail(Widget icon, String label, String value) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        leading: icon,
        title: Text(label),
        subtitle: Text(value),
      ),
    );
  }
}