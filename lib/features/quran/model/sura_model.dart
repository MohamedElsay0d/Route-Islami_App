class SuraModel {
  const SuraModel({
    required this.number,
    required this.arabicName,
    required this.ayahCount,
    required this.startPage,
    required this.revelationPlace,
  });

  final int number;
  final String arabicName;
  final int ayahCount;
  final int startPage;
  final String revelationPlace;
}
