/// Formats [time] like the sample data, e.g. `3:30am` or `12:05pm`.
String formatTime(DateTime time) {
  final int hour12 = time.hour % 12 == 0 ? 12 : time.hour % 12;
  final String minute = time.minute.toString().padLeft(2, '0');
  final String suffix = time.hour < 12 ? 'am' : 'pm';
  return '$hour12:$minute$suffix';
}
