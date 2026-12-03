class PrayerModel {
  final String name;
  final DateTime time;

  PrayerModel({required this.name, required this.time});

  factory PrayerModel.fromJson(Map<String, dynamic> json) {
    return PrayerModel(
      name: json['name'],
      time: DateTime.parse(json['time']),
    );
  }
}