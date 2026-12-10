import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';
import '../theme.dart';
import '../widgets/exam_card.dart';
import 'exam_card_details_screen.dart';

class ExamListScreen extends StatefulWidget {
  const ExamListScreen({super.key});

  @override
  State<ExamListScreen> createState() => _ExamListScreenState();
}

class _ExamListScreenState extends State<ExamListScreen> {
    final List<Exam> exams = [
      Exam(
        subjectName: 'Структурно програрмирање',
        date: DateTime(2026, 6, 15, 10, 0),
        labs: ['Лабораторија 1', 'Лабораторија 2'],
      ),
      Exam(
        subjectName: 'Дискретна математика',
        date: DateTime(2026, 6, 16, 14, 0),
        labs: ['Лабораторија 1', 'Лабораторија 215', 'Лабораторија 13'],
      ),
      Exam(
        subjectName: 'Калкулус',
        date: DateTime(2026, 9, 12, 9, 0),
        labs: ['Лабораторија 200АБ', 'Лабораторија 13'],
      ),
      Exam(
        subjectName: 'Професионални вештини',
        date: DateTime(2026, 9, 18, 11, 0),
        labs: ['Лабораторија 138', 'Лабораторија 117'],
      ),
      Exam(
        subjectName: 'Вовед во наука за податоци',
        date: DateTime(2026, 9, 27, 13, 0),
        labs: ['Лабораторија 117', 'Лабораторија 200', 'Лабораторија 215'],
      ),
      Exam(
        subjectName: 'Алгоритми и податочни структури',
        date: DateTime(2027, 1, 15, 15, 0),
        labs: ['Лабораторија 138', 'Лабораторија 2', 'Лабораторија 3', 'Лабораторија 13'],
      ),
      Exam(
        subjectName: 'Бизнис статистика',
        date: DateTime(2027, 1, 21, 17, 0),
        labs: ['Лабораторија 2', 'Лабораторија 3', 'Лабораторија 13'],
      ),
      Exam(
        subjectName: 'Машинско учење',
        date: DateTime(2027, 1, 28, 10, 0),
        labs: ['Лабораторија 138', 'Лабораторија 117', 'Лабораторија 200АБ'],
      ),
      Exam(
        subjectName: 'Вештачка интелигенција',
        date: DateTime(2026, 2, 5, 14, 0),
        labs: ['Лабораторија 215', 'Лабораторија 13'],
      ),
      Exam(
        subjectName: 'Компјутерски мрежи',
        date: DateTime(2026, 2, 7, 9, 0),
        labs: ['Лабораторија 138', 'Лабораторија 117', 'Лабораторија 200АБ', 'Лабораторија 215'],
      ),
    ];

    //exams.sort((a, b) => a.date.compareTo(b.date));

    String cl_status = "Сите";
    String cl_query = "";
    String? cl_room = null;
    bool cl_asc = true;

    @override
    Widget build(BuildContext context){
      final now  = DateTime.now();
      final isDark = Theme.of(context).brightness == Brightness.dark;

      final sorted = exams.toList();
      sorted.sort((a, b) => a.date.compareTo(b.date));

      final upcoming = sorted.where((exam) => exam.date.isAfter(now));
      final Exam? nextExam = upcoming.isNotEmpty ? upcoming.first : null;
      final rooms = exams.expand((exam) => exam.labs).toSet().toList()..sort();

      var filter_exams = sorted.where((e) {
      final isPast = e.date.isBefore(now);
      final matchesStatus = cl_status == 'Сите' ||
          (cl_status == 'Поминати' && isPast) ||
          (cl_status == 'Идни' && !isPast);
      final matchesQuery =
          e.subjectName.toLowerCase().contains(cl_query.toLowerCase());
      final matchesRoom = cl_room == null || e.labs.contains(cl_room);
      return matchesStatus && matchesQuery && matchesRoom;
    }).toList();

      if (!cl_asc) {
        filter_exams = filter_exams.reversed.toList();
      }

      return Scaffold(
        appBar: AppBar(
          title: const Text('Распоред за испити - 223232'),
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          actions: [
            IconButton(
              icon: Icon(cl_asc ? Icons.arrow_upward : Icons.arrow_downward),
              onPressed: () {
                setState(() {
                  cl_asc = !cl_asc;
                });
              },
            ),
            IconButton(
              icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                setState(() {
                  themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark;
                });
              },
            )
          ]
        ),
        body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Пребарај предмет',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => cl_query = value),
            ),
          ),
                    Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 8,
              children: [
                for (final option in ['Сите', 'Идни', 'Поминати'])
                  ChoiceChip(
                    label: Text(option),
                    selected: cl_status == option,
                    onSelected: (_) => setState(() => cl_status = option),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButtonFormField<String?>(
              isExpanded: true,
              initialValue: cl_room,
              key: ValueKey(cl_room),
              decoration: const InputDecoration(
                labelText: 'Просторија',
                prefixIcon: Icon(Icons.meeting_room),
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('Сите простории')),
                for (final room in rooms)
                  DropdownMenuItem(value: room, child: Text(room)),
              ],
              onChanged: (value) => setState(() => cl_room = value),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: filter_exams.isEmpty
                ? const Center(child: Text('Нема пронајдени испити'))
                : ListView.builder(
                    itemCount: filter_exams.length,
                    itemBuilder: (context, index) {
                      final exam = filter_exams[index];
                      return ExamCard(
                        exam: exam,
                        isNext: exam == nextExam,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ExamCardDetailsScreen(exam: exam),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Chip(label: Text('Вкупно испити: ${exams.length}')),
          ],
        ),
      ),
    );
  }
}