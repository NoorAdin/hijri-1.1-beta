/// Date conversion result model containing both Hijri and Gregorian date representations.
class DateConversionResult {
  /// The Hijri date component of the conversion.
  final HijriDateModel hijri;

  /// The Gregorian date component of the conversion.
  final GregorianDateModel gregorian;

  const DateConversionResult({
    required this.hijri,
    required this.gregorian,
  });

  @override
  String toString() =>
      'DateConversionResult(hijri: $hijri, gregorian: $gregorian)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DateConversionResult &&
          runtimeType == other.runtimeType &&
          hijri == other.hijri &&
          gregorian == other.gregorian;

  @override
  int get hashCode => hijri.hashCode ^ gregorian.hashCode;
}

/// Represents a Hijri (Islamic) date with day, month, year, and optional hijri century.
class HijriDateModel {
  final int day;
  final int month;
  final int year;
  final String? monthName;

  const HijriDateModel({
    required this.day,
    required this.month,
    required this.year,
    this.monthName,
  });

  /// Returns formatted Hijri date string.
  String get formatted {
    final monthNames = [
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
    final name = monthName ?? monthNames[(month - 1).clamp(0, 11)];
    return '$day $name $year AH';
  }

  @override
  String toString() => formatted;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HijriDateModel &&
          runtimeType == other.runtimeType &&
          day == other.day &&
          month == other.month &&
          year == other.year;

  @override
  int get hashCode => day.hashCode ^ month.hashCode ^ year.hashCode;
}

/// Represents a Gregorian date with day, month, and year.
class GregorianDateModel {
  final int day;
  final int month;
  final int year;

  const GregorianDateModel({
    required this.day,
    required this.month,
    required this.year,
  });

  /// Returns formatted Gregorian date string.
  String get formatted {
    final monthNames = [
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
    final name = monthNames[(month - 1).clamp(0, 11)];
    return '$name $day, $year';
  }

  @override
  String toString() => formatted;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GregorianDateModel &&
          runtimeType == other.runtimeType &&
          day == other.day &&
          month == other.month &&
          year == other.year;

  @override
  int get hashCode => day.hashCode ^ month.hashCode ^ year.hashCode;
}