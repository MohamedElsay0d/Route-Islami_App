import 'package:intl/intl.dart';
import 'package:islami_app/features/prayer_times/model/pray_model.dart';

class PrayerTimesModel {
  const PrayerTimesModel({
    required this.date,
    required this.prayers,
    required this.gregorianDate,
    required this.hijriDate,
    required this.weekday,
  });

  final DateTime date;
  final List<PrayerModel> prayers;
  final String gregorianDate;
  final String hijriDate;
  final String weekday;

  static const Map<String, String> _prayerNames = {
    'Fajr': 'الفجر',
    'Dhuhr': 'الظهر',
    'Asr': 'العصر',
    'Maghrib': 'المغرب',
    'Isha': 'العشاء',
  };

  factory PrayerTimesModel.fromJson(Map<String, dynamic> json) {
    final timings = json['timings'] as Map<String, dynamic>;
    final dateJson = json['date'] as Map<String, dynamic>;
    final gregorian = dateJson['gregorian'] as Map<String, dynamic>;
    final hijri = dateJson['hijri'] as Map<String, dynamic>;
    final hijriMonth = hijri['month'] as Map<String, dynamic>;

    final date = _parseDate(gregorian['date'] as String);

    return PrayerTimesModel(
      date: date,
      prayers: [
        for (final entry in _prayerNames.entries)
          PrayerModel(
            name: entry.value,
            time: _parseTime(timings[entry.key] as String, date),
          ),
      ],
      gregorianDate: DateFormat('dd MMM yyyy', 'ar').format(date),
      hijriDate: _formatHijriDate(hijri, hijriMonth),
      weekday: DateFormat('EEEE', 'ar').format(date),
    );
  }

  static DateTime _parseDate(String value) {
    final parts = value.split('-');

    return DateTime(
      int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
    );
  }

  static DateTime _parseTime(String value, DateTime date) {
    // بعض ردود الـ API بترجّع الوقت وبعده timezone مثل: "04:22 (EEST)"
    final cleanValue = value.split(' ').first.trim();
    final parts = cleanValue.split(':');

    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }

  static String _formatHijriDate(
    Map<String, dynamic> hijri,
    Map<String, dynamic> month,
  ) {
    final day = hijri['day'] as String;
    final monthName = month['ar'] as String? ?? month['en'] as String;
    final year = hijri['year'] as String;

    return '$day $monthName $year هـ';
  }
}
