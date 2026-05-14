import 'package:easy_localization/easy_localization.dart';

class DateFormatters {
  /// Formats a date for the class attendance API query.
  static String formatAttendanceApiDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  /// Formats a date for the class attendance filter header.
  static String formatAttendanceFilterDate(DateTime date) {
    return DateFormat('MMMM dd, yyyy').format(date);
  }

  /// Formats the summary title for the selected attendance date.
  static String formatAttendanceSummaryTitle(DateTime date) {
    final DateTime now = DateTime.now();
    final bool isToday =
        date.year == now.year && date.month == now.month && date.day == now.day;
    if (isToday) {
      return "Today's Summary";
    }
    return '${DateFormat('EEEE').format(date)} Summary';
  }

  /// Formats the month title used in the attendance date picker.
  static String formatAttendanceMonthYear(DateTime date) {
    return DateFormat('MMMM yyyy').format(date);
  }

  static String formatDate(DateTime date) {
    return DateFormat('EEEE, MMMM d, yyyy').format(date);
  }

  static String formatTodayDate() {
    final now = DateTime.now();
    return DateFormat('EEEE, MMMM d, yyyy').format(now);
  }

  static String formatAssignmentTime(DateTime date) {
    final formatter = DateTime.utc(date.year, date.month, date.day, 23, 59, 59);
    return formatter.toIso8601String();
  }

  static String formatAssignmentSubmitDate(String submittedAt) {
    final submitDate = DateTime.parse(submittedAt).toLocal();
    return DateFormat('MMM d, yyyy').format(submitDate);
  }

  static String formatAssignmentDueDate(String dueAt) {
    final dueDate = DateTime.parse(dueAt).toLocal();
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final due = DateTime(dueDate.year, dueDate.month, dueDate.day);

    final formattedDate = DateFormat('MMM d, yyyy').format(dueDate);

    if (due == today) {
      return 'Due : Today $formattedDate';
    } else if (due == tomorrow) {
      return 'Due : Tomorrow $formattedDate';
    } else {
      return 'Due : $formattedDate';
    }
  }

  String formatTime(String date) {
    final d = DateTime.parse(date).toLocal();
    final now = DateTime.now();
    final diff = now.difference(d);

    if (diff.inSeconds < 5) return 'Just now';

    if (diff.inMinutes < 1) return '${diff.inSeconds}s ago';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';

    // 1h..23h -> "xh ago"
    if (diff.inHours < 24) return '${diff.inHours}h ago';

    // 24h+ -> "16 Jan 2026"
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  String timeAgo(DateTime date) {
    final duration = DateTime.now().difference(date);

    if (duration.inSeconds < 60) {
      final s = duration.inSeconds;
      return '$s ${s == 1 ? 'second' : 'seconds'}';
    }

    if (duration.inMinutes < 60) {
      final m = duration.inMinutes;
      return '$m ${m == 1 ? 'minute' : 'minutes'}';
    }

    if (duration.inHours < 24) {
      final h = duration.inHours;
      return '$h ${h == 1 ? 'hour' : 'hours'}';
    }

    if (duration.inDays < 30) {
      final d = duration.inDays;
      return '$d ${d == 1 ? 'day' : 'days'}';
    }

    if (duration.inDays < 365) {
      final mo = (duration.inDays / 30).floor();
      return '$mo ${mo == 1 ? 'month' : 'months'}';
    }

    final y = (duration.inDays / 365).floor();
    return '$y ${y == 1 ? 'year' : 'years'}';
  }

  String timeAgoShort(DateTime date) {
    final duration = DateTime.now().difference(date);
    if (duration.inSeconds < 60) return '${duration.inSeconds}s';
    if (duration.inMinutes < 60) return '${duration.inMinutes}m ';
    if (duration.inHours < 24) return '${duration.inHours}h ';
    return '${duration.inDays}d ';
  }
}
