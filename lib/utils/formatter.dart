String twoDigits(int n) => n.toString().padLeft(2, '0');

String formatDate(DateTime d) => "${twoDigits(d.day)}.${twoDigits(d.month)}.${d.year}";

String formatTime(DateTime d) => "${twoDigits(d.hour)}:${twoDigits(d.minute)}";