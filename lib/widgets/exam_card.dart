import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';
import '../utils/formatter.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;
  final bool isNext;

  const ExamCard({super.key, required this.exam, required this.onTap, this.isNext = false});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.date.isBefore(DateTime.now());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // final t = exam.date; 
    // final date = '${t.day}.${t.month}.${t.year}';
    // final time = '${t.hour}:${t.minute.toString().padLeft(2, '0')}';

    Color color;
    String status;
    if (isPast) {
      color = isDark ? Colors.red[300]! : Colors.red[200]!;
      status = 'Поминат испит';
    } else if (isNext) {
      color = isDark ? Colors.purple[300]! : Colors.purple[200]!;
      status = 'Следен испит';
    } else {
      color = isDark ? Colors.blue[300]! : Colors.blue[200]!;
      status = 'Иден испит';
    }

    return Card(
      color: color,
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0), 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Chip(label: Text(status)),
                ],
              ),
              const SizedBox(height: 8.0),
              cl_row(const Icon(Icons.calendar_today), formatDate(exam.date)),
              cl_row(const Icon(Icons.access_time), formatTime(exam.date)),
              cl_row(const Icon(Icons.meeting_room), exam.labs.join(', ')),
            ],
        )),
      )
    );
  }
}

Widget cl_row(Icon icon, String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      children: [
        icon,
        const SizedBox(width: 8.0),
        Expanded(child: Text(text)),
      ],
    ),
  );
}