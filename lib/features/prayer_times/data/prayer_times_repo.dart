import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:islami_app/core/network/ipv4_http_client.dart';
import 'package:islami_app/features/prayer_times/model/prayer_time_model.dart';

class PrayerTimesRepo {
  PrayerTimesRepo({http.Client? client})
      : _client = client ?? createIPv4HttpClient();

  static const String _baseUrl = 'https://api.aladhan.com/v1';
  static const Duration _timeOut = Duration(seconds: 15);

  final http.Client _client;

  Future<PrayerTimesModel> getPrayerTimes({
    DateTime? date,
    String city = 'cairo',
    String country = 'egypt',
  }) async {
    final targetDate = date ?? DateTime.now();
    final formattedDate = DateFormat('dd-MM-yyyy').format(targetDate);

    final uri = Uri.parse('$_baseUrl/timingsByCity/$formattedDate').replace(
      queryParameters: {
        'city': city,
        'country': country,
      },
    );

    http.Response response;

    try {
      response = await _client.get(uri).timeout(_timeOut);
    } on TimeoutException {
      throw const PrayerTimesApiException(
        'Request timed out. Check your connection.',
      );
    } catch (error) {
      throw PrayerTimesApiException('Network error: $error');
    }

    if (response.statusCode != 200) {
      throw PrayerTimesApiException(
        'Request failed with status ${response.statusCode}.',
      );
    }

    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));

      if (decoded is! Map<String, dynamic>) {
        throw const PrayerTimesApiException('Unexpected response format.');
      }

      if (decoded['code'] != 200) {
        throw PrayerTimesApiException(
          decoded['status']?.toString() ?? 'Unknown API error.',
        );
      }

      final data = decoded['data'];

      if (data is! Map<String, dynamic>) {
        throw const PrayerTimesApiException('Unexpected response format.');
      }

      return PrayerTimesModel.fromJson(data);
    } on FormatException {
      throw const PrayerTimesApiException('Invalid JSON response.');
    }
  }

  void dispose() => _client.close();
}

class PrayerTimesApiException implements Exception {
  const PrayerTimesApiException(this.message);

  final String message;

  @override
  String toString() => message;
}