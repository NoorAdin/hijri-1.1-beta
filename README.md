# Hijri-Gregorian Date Converter

A Flutter app to convert between Hijri (Islamic) and Gregorian dates with ease of use.

## Features

- **Bidirectional Conversion**: Convert from Hijri to Gregorian, or from Gregorian to Hijri
- **Real-time Input**: Enter dates directly with text fields and dropdowns
- **Today's Date**: Quick access to current date in both calendars
- **Copy to Clipboard**: Easily copy the converted dates
- **Input Validation**: Validates day, month, and year inputs
- **Material Design 3**: Modern UI with teal color scheme

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  hijri_date: ^1.1.0
  intl: ^0.19.0
  provider: ^6.1.0
```

## Project Structure

```
lib/
  main.dart                        # App entry point
  models/
    date_models.dart              # Data models
  providers/
    date_conversion_provider.dart # State management
  screens/
    conversion_screen.dart       # Main UI screen
  services/
    date_conversion_service.dart   # Date conversion logic
  widgets/
    common_widgets.dart          # Reusable widgets
```

## Getting Started

1. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run the App**:
   ```bash
   flutter run
   ```

3. **Build for Android**:
   ```bash
   flutter build apk
   ```

## Usage

1. **Select Conversion Direction**: Toggle between "Hijri → Gregorian" or "Gregorian → Hijri"
2. **Enter Date**: Input day, select month from dropdown, and enter year
3. **Convert**: Tap "Convert Date" button
4. **Copy**: Tap "Copy to Clipboard" to copy both dates

## Package Reference

- [hijri_date](https://pub.dev/packages/hijri_date) - Islamic Hijri calendar library
- [provider](https://pub.dev/packages/provider) - State management
- [intl](https://pub.dev/packages/intl) - Internationalization