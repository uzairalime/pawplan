import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

extension ScreenPadding on num {
  SizedBox get ph => SizedBox(height: h);

  SizedBox get pw => SizedBox(width: w);
}

Size displaySize(BuildContext context) {
  return MediaQuery.sizeOf(context);
}

double displayHeight(BuildContext context) {
  return MediaQuery.sizeOf(context).height;
}

double displayWidth(BuildContext context) {
  return MediaQuery.sizeOf(context).width;
}

/// Parses a `HH:mm` class time into a `DateTime` anchored to the provided day.
DateTime? parseClassTime(String? rawTime, DateTime now) {
  final String? value = rawTime?.trim();
  if (value == null || value.isEmpty) {
    return null;
  }

  try {
    final DateTime parsed = DateFormat('HH:mm').parseStrict(value);
    return DateTime(now.year, now.month, now.day, parsed.hour, parsed.minute);
  } catch (_) {
    return null;
  }
}


extension FutureExt<T> on Future<T> {
  /// Returns a Future that completes as void and don't care about the result.
  /// This is useful when you want to ignore the result/error of a Future.
  static Future<void> allSettled<T>(
    Iterable<Future<T>> futures, {
    void Function(T successValue)? cleanUp,
    void Function(Object error, StackTrace? stackTrace)? onError,
  }) async {
    int remaining = futures.length;
    final completor = Completer<void>();
    // Handle an error from any of the futures.
    void handleError(Object theError, StackTrace theStackTrace) {
      remaining--;
      onError?.call(theError, theStackTrace);
      if (remaining == 0) completor.complete();
    }

    try {
      for (var future in futures) {
        future.then((T value) {
          remaining--;
          cleanUp?.call(value);
          if (remaining == 0) completor.complete();
        }, onError: handleError);
      }
    } catch (e, st) {
      onError?.call(e, st);
    }
    return completor.future;
  }
}

extension DateTimeExt on DateTime {
  /// Formats homework due labels:
  /// `⏰ Today, h:mm a`, `⏰ Tomorrow, h:mm a`, otherwise `MMMM d, y`.
  String get homeworkDueLabel {
    final localDue = toLocal();
    final now = DateTime.now();
    final dueDate = DateTime(localDue.year, localDue.month, localDue.day);
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    if (dueDate == today) {
      return ' Today, ${DateFormat('h:mm a').format(localDue)}';
    }

    if (dueDate == tomorrow) {
      return ' Tomorrow, ${DateFormat('h:mm a').format(localDue)}';
    }

    return DateFormat('MMMM d, y').format(localDue);
  }

  String toRelativeTime() {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return '1 day ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return weeks == 1 ? '1 week ago' : '$weeks weeks ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return months == 1 ? '1 month ago' : '$months months ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return years == 1 ? '1 year ago' : '$years years ago';
    }
  }

  /// Returns the 3-letter month abbreviation for this date.
  String get monthAbbreviation {
    const months = <String>[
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
    return months[month - 1];
  }

  /// Formats date as 'yyyy-MM-dd' for API queries.
  String get apiDateString {
    return DateFormat('yyyy-MM-dd').format(DateUtils.dateOnly(this));
  }

  /// Formats date as 'E' (single letter weekday) for schedule selectors.
  String get weekdayLabel {
    return DateFormat('E').format(DateUtils.dateOnly(this));
  }

  /// Formats date as 'dd' (day of month) for schedule selectors.
  String get dayLabel {
    return DateFormat('dd').format(DateUtils.dateOnly(this));
  }

  /// Formats date as 'EEEE, MMMM dd' (e.g., "Monday, April 15").
  String get fullDateLabel {
    return DateFormat('EEEE, MMMM dd').format(DateUtils.dateOnly(this));
  }

  /// Generic date formatter with custom pattern.
  /// Example: date.format('yyyy-MM-dd HH:mm')
  String format(String pattern) {
    return DateFormat(pattern).format(this);
  }
}

extension ByteFormattingExt on int {
  /// Converts bytes into a compact human-readable size string.
  String get toReadableBytes {
    if (this <= 0) return '0 B';

    const units = <String>['B', 'KB', 'MB', 'GB', 'TB'];
    double size = toDouble();
    int unitIndex = 0;

    while (size >= 1024 && unitIndex < units.length - 1) {
      size /= 1024;
      unitIndex++;
    }

    final formatted = unitIndex == 0
        ? size.toStringAsFixed(0)
        : size.toStringAsFixed(1);
    return '$formatted ${units[unitIndex]}';
  }
}

extension StringExt on String {
  String get capitalize {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  String get toCamelCaseWords {
    if (trim().isEmpty) return this;

    final withSpaces = trim()
        .replaceAllMapped(
          RegExp(r'([a-z])([A-Z])'),
          (match) => '${match.group(1)} ${match.group(2)}',
        )
        .replaceAll('_', ' ')
        .replaceAll('-', ' ');

    return withSpaces
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .map((word) => word.capitalize)
        .join(' ');
  }
}

// extension TeacherProfileDataExt on TeacherProfileData? {
//   /// Returns the teacher's name with a safe fallback.
//   String get displayName {
//     return _trimOrFallback(this?.teacher.name, 'Teacher');
//   }



//   /// Returns the school country with a safe fallback.
//   String get displaySchoolCountry {
//     return _trimOrFallback(this?.teacher.school?.country, 'N/A');
//   }

//   /// Returns the formatted school address with all available parts.
  // String get displaySchoolAddress {
  //   final school = this?.teacher.school;
  //   final addressParts = <String>[
  //     if (_trimToNull(school?.streetAddress) case final String street) street,
  //     if (_trimToNull(school?.city) case final String city) city,
  //     if (_trimToNull(school?.stateProvince) case final String province)
  //       province,
  //     if (_trimToNull(school?.state) case final String state) state,
  //     if (_trimToNull(school?.zipCode) case final String zipCode) zipCode,
  //   ];

  //   if (addressParts.isEmpty) {
  //     return 'N/A';
  //   }

  //   return addressParts.join(', ');
  // }

//   /// Returns whether the teacher's school is currently active.
//   bool get isSchoolActive {
//     return this?.teacher.school?.isActive ?? false;
//   }

//   String _trimOrFallback(String? value, String fallback) {
//     return _trimToNull(value) ?? fallback;
//   }

//   String? _trimToNull(String? value) {
//     final trimmed = value?.trim();
//     if (trimmed == null || trimmed.isEmpty) {
//       return null;
//     }
//     return trimmed;
//   }
// }
