import 'package:intl/intl.dart' as intl;
import 'package:shamsi_date/shamsi_date.dart';

const Map<int, String> _persianMonths = {
  1: "فروردین",
  2: "اردیبهشت",
  3: "خرداد",
  4: "تیر",
  5: "اَمرداد",
  6: "شهریور",
  7: "مهر",
  8: "آبان",
  9: "آذر",
  10: "دی",
  11: "بهمن",
  12: "اسفند",
};

/// DateTime.weekday: Monday = 1 ... Sunday = 7
const Map<int, String> _persianWeekdays = {
  1: "دوشنبه",
  2: "سه‌شنبه",
  3: "چهارشنبه",
  4: "پنجشنبه",
  5: "آدینه",
  6: "شنبه",
  7: "یکشنبه",
};

extension AppDate on DateTime {
  String dateToYMMMdPersian() {
    final jalaliDate = toJalali();
    final nf = intl.NumberFormat("", "fa");

    final year = nf.format(jalaliDate.year);
    final month = nf.format(jalaliDate.month);
    final monthName = _persianMonths[jalaliDate.month];
    final day = nf.format(jalaliDate.day);

    return "$day ${monthName ?? month} $year";
  }

  String dateToMMMdPersian() {
    final jalaliDate = toJalali();
    final nf = intl.NumberFormat("", "fa");

    final month = nf.format(jalaliDate.month);
    final monthName = _persianMonths[jalaliDate.month];
    final day = nf.format(jalaliDate.day);

    return "$day ${monthName ?? month}";
  }

  String timeToStringPersian() {
    final nf = intl.NumberFormat("00", "fa");

    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    final period = hour < 12 ? "ق.ظ" : "ب.ظ";

    return "${nf.format(hour12)}:${nf.format(minute)} $period";
  }

  String dateTimeToStringPersian() {
    return "${dateToMMMdPersian()} ${timeToStringPersian()}";
  }

  String dateToStringWithDayPersian() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    final dateToCheck = DateTime(year, month, day);

    if (dateToCheck == today) {
      return "امروز";
    } else if (dateToCheck == yesterday) {
      return "دیروز";
    }

    return _persianWeekdays[weekday]!;
  }
}