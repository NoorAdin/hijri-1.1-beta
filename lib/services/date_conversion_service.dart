import 'package:hijri_date/hijri.dart';
import '../models/date_models.dart';

/// Service for converting between Hijri and Gregorian dates.
/// Uses the hijri_date package for accurate Islamic calendar calculations.
class DateConversionService {
  // Hijri month names for display
  static const List<String> _hijriMonthNames = [
    'Muharram',
    'Safar',
    'Rabi al-Awwal',
    'Rabi al-Thani',
    'Jumada al-Awwal',
    'Jumada al-Thani',
    'Rajab',
    "Sha'ban",
    'Ramadan',
    'Shawwal',
    'Dhu al-Qidah',
    'Dhu al-Hijjah',
  ];

  // Gregorian month names
  static const List<String> _gregorianMonthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  /// Converts a Hijri date to Gregorian date.
  ///
  /// [day] - Day of the month (1-30)
  /// [month] - Month number (1-12)
  /// [year] - Hijri year
  GregorianDateModel convertHijriToGregorian({
    required int day,
    required int month,
    required int year,
  }) {
    // Validate inputs
    _validateHijriDate(day: day, month: month, year: year);

    // Create Hijri date and convert to Gregorian
    final hijriDate = HijriDate.fromHijri(year, month, day);
    final gregorian = hijriDate.hijriToGregorian();

    return GregorianDateModel(
      day: gregorian.day,
      month: gregorian.month,
      year: gregorian.year,
    );
  }

  /// Converts a Gregorian date to Hijri date.
  ///
  /// [day] - Day of the month (1-31)
  /// [month] - Month number (1-12)
  /// [year] - Gregorian year
  HijriDateModel convertGregorianToHijri({
    required int day,
    required int month,
    required int year,
  }) {
    // Validate inputs
    _validateGregorianDate(day: day, month: month, year: year);

    // Create Gregorian date and convert to Hijri
    final gregorianDate = DateTime(year, month, day);
    final hijri = HijriDate.fromDate(gregorianDate);

    return HijriDateModel(
      day: hijri.hDay,
      month: hijri.hMonth,
      year: hijri.hYear,
      monthName: _hijriMonthNames[hijri.hMonth - 1],
    );
  }

  /// Converts between Hijri and Gregorian dates.
  ///
  /// [day] - Day of the month
  /// [month] - Month number (1-12)
  /// [year] - Year
  /// [isFromHijri] - If true, converts from Hijri to Gregorian; otherwise vice versa
  DateConversionResult convert({
    required int day,
    required int month,
    required int year,
    required bool isFromHijri,
  }) {
    if (isFromHijri) {
      final hijriDate = HijriDate.fromHijri(year, month, day);
      final gregorian = hijriDate.hijriToGregorian();
      final gregorianDateModel = GregorianDateModel(
        day: gregorian.day,
        month: gregorian.month,
        year: gregorian.year,
      );
      return DateConversionResult(
        hijri: HijriDateModel(
          day: day,
          month: month,
          year: year,
          monthName: _hijriMonthNames[month - 1],
        ),
        gregorian: gregorianDateModel,
      );
    } else {
      final hijri = HijriDate.fromDate(DateTime(year, month, day));
      return DateConversionResult(
        hijri: HijriDateModel(
          day: hijri.hDay,
          month: hijri.hMonth,
          year: hijri.hYear,
          monthName: _hijriMonthNames[hijri.hMonth - 1],
        ),
        gregorian: GregorianDateModel(
          day: day,
          month: month,
          year: year,
        ),
      );
    }
  }

  /// Gets the current date in both calendars.
  DateConversionResult getCurrentDate() {
    final now = DateTime.now();
    final hijri = HijriDate.fromDate(now);
    final gregorian = hijri.hijriToGregorian();

    return DateConversionResult(
      hijri: HijriDateModel(
        day: hijri.hDay,
        month: hijri.hMonth,
        year: hijri.hYear,
        monthName: _hijriMonthNames[hijri.hMonth - 1],
      ),
      gregorian: GregorianDateModel(
        day: now.day,
        month: now.month,
        year: now.year,
      ),
    );
  }

  /// Validates a Hijri date.
  void _validateHijriDate({
    required int day,
    required int month,
    required int year,
  }) {
    if (month < 1 || month > 12) {
      throw ArgumentError.value(
        month,
        'month',
        'Invalid Hijri month. Must be between 1 and 12.',
      );
    }
    if (day < 1 || day > 30) {
      throw ArgumentError.value(
        day,
        'day',
        'Invalid Hijri day. Must be between 1 and 30.',
      );
    }
    if (year < 1) {
      throw ArgumentError.value(
        year,
        'year',
        'Invalid Hijri year. Must be a positive number.',
      );
    }
  }

  /// Validates a Gregorian date.
  void _validateGregorianDate({
    required int day,
    required int month,
    required int year,
  }) {
    if (month < 1 || month > 12) {
      throw ArgumentError.value(
        month,
        'month',
        'Invalid Gregorian month. Must be between 1 and 12.',
      );
    }
    if (day < 1 || day > 31) {
      throw ArgumentError.value(
        day,
        'day',
        'Invalid Gregorian day. Must be between 1 and 31.',
      );
    }
    if (year < 1) {
      throw ArgumentError.value(
        year,
        'year',
        'Invalid Gregorian year. Must be a positive number.',
      );
    }
    // Validate day for specific month
    final daysInMonth = DateTime(year, month + 1, 0).day;
    if (day > daysInMonth) {
      throw ArgumentError.value(
        day,
        'day',
        'Invalid day for month. Month has only $daysInMonth days.',
      );
    }
  }

  /// Returns list of Hijri month names.
  List<String> get hijriMonthNames => List.unmodifiable(_hijriMonthNames);

  /// Returns list of Gregorian month names.
  List<String> get gregorianMonthNames => List.unmodifiable(_gregorianMonthNames);
}