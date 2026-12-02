import '../../core/constants/constants.dart';

/// « JUIN » pour le badge de date.
String formatMonthShort(DateTime date) =>
    AppStrings.monthsShort[date.month - 1];

/// « 28 juin ».
String formatDayMonth(DateTime date) =>
    '${date.day} ${AppStrings.months[date.month - 1]}';

/// « 20:30 ».
String formatTime(DateTime date) =>
    '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
