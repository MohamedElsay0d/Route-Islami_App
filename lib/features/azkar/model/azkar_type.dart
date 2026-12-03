import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_assets.dart';

enum AzkarType {
  morning,
  evening;

  String get title =>
      this == AzkarType.morning ? 'Morning Azkar' : 'Evening Azkar';

  String get arabicTitle =>
      this == AzkarType.morning ? 'أذكار الصباح' : 'أذكار المساء';

  String get subtitle => this == AzkarType.morning
      ? 'بداية يومك بذكر الله وطمأنينة القلب'
      : 'سكينة المساء وراحة البال قبل النوم';

  String get imagePath => this == AzkarType.morning
      ? AppAssets.morningAzkar
      : AppAssets.eveningAzkar;

  IconData get icon => this == AzkarType.morning
      ? Icons.wb_sunny_rounded
      : Icons.nightlight_round;

  static AzkarType fromSegment(String? segment) {
    return segment == 'evening' ? AzkarType.evening : AzkarType.morning;
  }
}
