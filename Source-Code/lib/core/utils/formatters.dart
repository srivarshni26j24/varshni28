import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  static final DateFormat _shortDate = DateFormat('MMM d, yyyy');

  static String formatDate(DateTime date) => _shortDate.format(date);

  static String formatProgressPercent(double progress) {
    final clamped = progress.clamp(0.0, 1.0);
    return '${(clamped * 100).round()}%';
  }
}
