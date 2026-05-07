import 'package:flutter/foundation.dart';
import '../models/date_models.dart';
import '../services/date_conversion_service.dart';

/// Provider for date conversion state management using ChangeNotifier.
class DateConversionProvider extends ChangeNotifier {
  final DateConversionService _service;

  DateConversionResult? _conversionResult;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isFromHijri = true; // true = Hijri to Gregorian, false = Gregorian to Hijri

  // Input values
  int _inputDay = 1;
  int _inputMonth = 1;
  int _inputYear = 1445;

  DateConversionProvider({DateConversionService? service})
      : _service = service ?? DateConversionService();

  // Getters
  DateConversionResult? get conversionResult => _conversionResult;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isFromHijri => _isFromHijri;
  int get inputDay => _inputDay;
  int get inputMonth => _inputMonth;
  int get inputYear => _inputYear;

  /// Sets the conversion direction.
  void setConversionDirection(bool fromHijri) {
    if (_isFromHijri != fromHijri) {
      _isFromHijri = fromHijri;
      _conversionResult = null;
      _errorMessage = null;
      notifyListeners();
    }
  }

  /// Updates the day input.
  void setDay(int day) {
    if (_inputDay != day) {
      _inputDay = day;
      _conversionResult = null;
      _errorMessage = null;
      notifyListeners();
    }
  }

  /// Updates the month input.
  void setMonth(int month) {
    if (_inputMonth != month) {
      _inputMonth = month;
      _conversionResult = null;
      _errorMessage = null;
      notifyListeners();
    }
  }

  /// Updates the year input.
  void setYear(int year) {
    if (_inputYear != year) {
      _inputYear = year;
      _conversionResult = null;
      _errorMessage = null;
      notifyListeners();
    }
  }

  /// Performs the date conversion.
  Future<void> convert() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Add a small delay for UX (shows loading state)
      await Future<void>.delayed(const Duration(milliseconds: 300));

      _conversionResult = _service.convert(
        day: _inputDay,
        month: _inputMonth,
        year: _inputYear,
        isFromHijri: _isFromHijri,
      );
      _errorMessage = null;
    } on ArgumentError catch (e) {
      _errorMessage = e.toString();
      _conversionResult = null;
    } catch (e) {
      _errorMessage = 'Conversion failed: ${e.toString()}';
      _conversionResult = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Resets the input to default values.
  void reset() {
    _inputDay = 1;
    _inputMonth = 1;
    _inputYear = _isFromHijri ? 1445 : DateTime.now().year;
    _conversionResult = null;
    _errorMessage = null;
    notifyListeners();
  }

  /// Loads the current date.
  void loadCurrentDate() {
    final current = _service.getCurrentDate();
    _inputDay = current.gregorian.day;
    _inputMonth = current.gregorian.month;
    _inputYear = current.gregorian.year;
    _conversionResult = current;
    _errorMessage = null;
    notifyListeners();
  }

  /// Returns list of Hijri month names.
  List<String> get hijriMonthNames => _service.hijriMonthNames;

  /// Returns list of Gregorian month names.
  List<String> get gregorianMonthNames => _service.gregorianMonthNames;
}