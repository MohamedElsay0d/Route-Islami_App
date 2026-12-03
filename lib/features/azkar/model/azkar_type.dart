import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_assets.dart';

enum AzkarType {
  morning,
  evening,
  sleep,
  prayer;

  String get title => switch (this) {
    AzkarType.morning => 'أذكار الصباح',
    AzkarType.evening => 'أذكار المساء',
    AzkarType.sleep => 'أذكار النوم',
    AzkarType.prayer => 'أذكار الصلاة',
  };

  String get shortTitle => switch (this) {
    AzkarType.morning => 'الصباح',
    AzkarType.evening => 'المساء',
    AzkarType.sleep => 'النوم',
    AzkarType.prayer => 'الصلاة',
  };

  String get arabicTitle => title;

  String get subtitle => switch (this) {
    AzkarType.morning => 'بداية يومك بذكر الله وطمأنينة القلب',
    AzkarType.evening => 'سكينة المساء وراحة البال قبل النوم',
    AzkarType.sleep => 'أذكار النوم لتهدأ الروح وتطمئن النفس',
    AzkarType.prayer => 'أذكار الصلاة لتكون حاضر القلب في كل ركعة',
  };

  String? get imagePath => switch (this) {
    AzkarType.morning => AppAssets.morningAzkar,
    AzkarType.evening => AppAssets.eveningAzkar,
    AzkarType.sleep || AzkarType.prayer => null,
  };

  IconData get icon => switch (this) {
    AzkarType.morning => Icons.wb_sunny_rounded,
    AzkarType.evening => Icons.nightlight_round,
    AzkarType.sleep => Icons.bedtime_rounded,
    AzkarType.prayer => Icons.mosque_rounded,
  };

  static AzkarType fromSegment(String? segment) {
    return AzkarType.values.firstWhere(
      (type) => type.name == segment,
      orElse: () => AzkarType.morning,
    );
  }
}
