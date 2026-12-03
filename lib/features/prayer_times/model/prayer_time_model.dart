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

  factory PrayerTimesModel.fromJson(Map<String, dynamic> json) {
    final timings = json['timings'] as Map<String, dynamic>;
    final dateJson = json['date'] as Map<String, dynamic>;
    final gregorian = dateJson['gregorian'] as Map<String, dynamic>;
    final hijri = dateJson['hijri'] as Map<String, dynamic>;
    final hijriMonth = hijri['month'] as Map<String, dynamic>;

    final date = _parseDate(gregorian['date'] as String);

    const prayerNames = <String>[
      'Fajr',
      'Dhuhr',
      'Asr',
      'Maghrib',
      'Isha',
    ];

    return PrayerTimesModel(
      date: date,
      prayers: [
        for (final name in prayerNames)
          PrayerModel(
            name: name,
            time: _parseTime(timings[name] as String, date),
          ),
      ],
      gregorianDate: DateFormat('dd MMM yyyy').format(date),
      hijriDate: _formatHijriDate(hijri, hijriMonth),
      weekday: DateFormat('EEEE').format(date),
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
    final day = (hijri['day'] as String).padLeft(2, '0');
    final monthName = (month['en'] as String).substring(0, 3);
    final year = hijri['year'] as String;

    return '$day $monthName, $year';
  }
}