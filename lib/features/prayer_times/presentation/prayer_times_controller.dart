import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:islami_app/features/prayer_times/data/prayer_times_repo.dart';
import 'package:islami_app/features/prayer_times/model/pray_model.dart';
import 'package:islami_app/features/prayer_times/model/prayer_time_model.dart';


class PrayerTimesController extends ChangeNotifier {
  PrayerTimesController(this._repo) {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _onTick());
  }

  final PrayerTimesRepo _repo;
  late final Timer _timer;

  PrayerTimesModel? _today;
  PrayerModel? _tomorrowFajr;

  bool _isLoading = false;
  bool _isMuted = false;
  String? _error;

  DateTime _now = DateTime.now();

  PrayerTimesModel? get today => _today;
  PrayerModel? get tomorrowFajr => _tomorrowFajr;

  List<PrayerModel> get prayers =>
      _today?.prayers ?? const <PrayerModel>[];

  bool get isLoading => _isLoading;
  bool get isMuted => _isMuted;
  String? get error => _error;

  PrayerModel? get nextPrayer {
    final model = _today;

    if (model == null) return null;

    for (final prayer in model.prayers) {
      if (prayer.time.isAfter(_now)) {
        return prayer;
      }
    }

    return _tomorrowFajr;
  }

  /// بعد ما يخلص وقت العشاء، الصلاة الجاية بتكون فجر بكرة.
  /// في الحالة دي مفيش كارت النهارده المفروض يتعلّم كـ next.
  bool get nextPrayerIsTomorrow {
    final model = _today;

    if (model == null || _tomorrowFajr == null) return false;

    return !model.prayers.any((prayer) => prayer.time.isAfter(_now));
  }

  Duration get remaining {
    final next = nextPrayer;

    if (next == null) return Duration.zero;

    final difference = next.time.difference(_now);
    return difference.isNegative ? Duration.zero : difference;
  }

  String get countdown {
    final duration = remaining;

    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');

    return '$hours:$minutes:$seconds';
  }

  bool isNextPrayer(PrayerModel prayer) {
    return nextPrayer?.name == prayer.name;
  }

  Future<void> load() async {
    if (_isLoading) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);

    try {
      final results = await Future.wait<PrayerTimesModel>([
        _repo.getPrayerTimes(date: today),
        _repo.getPrayerTimes(date: tomorrow),
      ]);

      _today = results[0];
      _tomorrowFajr = results[1].prayers.firstWhere(
        (prayer) => prayer.name == 'Fajr',
      );
      _now = DateTime.now();

      debugPrint(
        'Prayer times loaded: ${_today?.gregorianDate} | '
        'next: ${nextPrayer?.name} | remaining: $countdown',
      );
    } catch (error) {
      _today = null;
      _tomorrowFajr = null;
      _error = error.toString();

      debugPrint('Prayer times error: $_error');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleMute() {
    _isMuted = !_isMuted;
    notifyListeners();
  }

  void _onTick() {
    final now = DateTime.now();
    final loadedDate = _today?.date;

    // اليوم اتغير؟ لازم نحمّل بيانات اليوم الجديد.
    if (loadedDate != null &&
        (now.year != loadedDate.year ||
            now.month != loadedDate.month ||
            now.day != loadedDate.day)) {
      unawaited(load());
      return;
    }

    _now = now;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}