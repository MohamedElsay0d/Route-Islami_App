import 'package:islami_app/features/azkar/model/azkar_item.dart';
import 'package:islami_app/features/azkar/model/azkar_type.dart';

abstract final class AzkarData {
  static const AzkarItem _sayyidAlIstighfar = AzkarItem(
    id: 'sayyid-al-istighfar',
    count: 1,
    text: 'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي، فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ.',
  );

  static const AzkarItem _bismillah = AzkarItem(
    id: 'bismillah',
    count: 3,
    text: 'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ، وَهُوَ السَّمِيعُ الْعَلِيمُ.',
  );

  static const AzkarItem _raditu = AzkarItem(
    id: 'raditu',
    count: 3,
    text: 'رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ نَبِيًّا.',
  );

  static const AzkarItem _hasbiyallah = AzkarItem(
    id: 'hasbiyallah',
    count: 7,
    text: 'حَسْبِيَ اللَّهُ لَا إِلَهَ إِلَّا هُوَ، عَلَيْهِ تَوَكَّلْتُ، وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ.',
  );

  static const AzkarItem _subhanAllah = AzkarItem(
    id: 'subhan-allah',
    count: 100,
    text: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ.',
  );

  static const AzkarItem _asbahna = AzkarItem(
    id: 'asbahna',
    count: 1,
    text: 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ.',
  );

  static const AzkarItem _bikaAsbahna = AzkarItem(
    id: 'bika-asbahna',
    count: 1,
    text: 'اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ النُّشُورُ.',
  );

  static const AzkarItem _amsayna = AzkarItem(
    id: 'amsayna',
    count: 1,
    text: 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ.',
  );

  static const AzkarItem _bikaAmsayna = AzkarItem(
    id: 'bika-amsayna',
    count: 1,
    text: 'اللَّهُمَّ بِكَ أَمْسَيْنَا، وَبِكَ أَصْبَحْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ الْمَصِيرُ.',
  );

  static const AzkarItem _ayatAlKursi = AzkarItem(
    id: 'ayat-al-kursi',
    count: 1,
    text: 'اللَّهُ لَا إِلَهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ، لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ، لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ، مَنْ ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلَّا بِإِذْنِهِ، يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ، وَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ، وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ، وَلَا يَئُودُهُ حِفْظُهُمَا، وَهُوَ الْعَلِيُّ الْعَظِيمُ.',
  );

  static const AzkarItem _surahIkhlas = AzkarItem(
    id: 'surah-ikhlas',
    count: 3,
    text: 'قُلْ هُوَ اللَّهُ أَحَدٌ، اللَّهُ الصَّمَدُ، لَمْ يَلِدْ وَلَمْ يُولَدْ، وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ.',
  );

  static const AzkarItem _surahFalaq = AzkarItem(
    id: 'surah-falaq',
    count: 3,
    text: 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ، مِنْ شَرِّ مَا خَلَقَ، وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ، وَمِنْ شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ، وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ.',
  );

  static const AzkarItem _surahNas = AzkarItem(
    id: 'surah-nas',
    count: 3,
    text: 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ، مَلِكِ النَّاسِ، إِلَهِ النَّاسِ، مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ، الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ، مِنَ الْجِنَّةِ وَالنَّاسِ.',
  );

  static const AzkarItem _a3udhu = AzkarItem(
    id: 'a3udhu',
    count: 3,
    text: 'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ.',
  );

  static const AzkarItem _bismikaAllahumma = AzkarItem(
    id: 'bismika-allahumma',
    count: 1,
    text: 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا.',
  );

  static const AzkarItem _allahummaAslamtu = AzkarItem(
    id: 'allahumma-aslamtu',
    count: 1,
    text: 'اللَّهُمَّ أَسْلَمْتُ نَفْسِي إِلَيْكَ، وَوَجَّهْتُ وَجْهِي إِلَيْكَ، وَفَوَّضْتُ أَمْرِي إِلَيْكَ، وَأَلْجَأْتُ ظَهْرِي إِلَيْكَ، رَغْبَةً وَرَهْبَةً إِلَيْكَ، لَا مَلْجَأَ وَلَا مَنْجَا مِنْكَ إِلَّا إِلَيْكَ، آمَنْتُ بِكِتَابِكَ الَّذِي أَنْزَلْتَ، وَبِنَبِيِّكَ الَّذِي أَرْسَلْتَ.',
  );

  static const AzkarItem _allahummaQini = AzkarItem(
    id: 'allahumma-qini',
    count: 3,
    text: 'اللَّهُمَّ قِنِي عَذَابَكَ يَوْمَ تَجْمَعُ عِبَادَكَ.',
  );

  static const AzkarItem _subhanAllah33 = AzkarItem(
    id: 'subhan-allah-33',
    count: 33,
    text: 'سُبْحَانَ اللَّهِ.',
  );

  static const AzkarItem _alhamdulillah33 = AzkarItem(
    id: 'alhamdulillah-33',
    count: 33,
    text: 'الْحَمْدُ لِلَّهِ.',
  );

  static const AzkarItem _allahuAkbar34 = AzkarItem(
    id: 'allahu-akbar-34',
    count: 34,
    text: 'اللَّهُ أَكْبَرُ.',
  );

  static const AzkarItem _astaghfirullah3 = AzkarItem(
    id: 'astaghfirullah-3',
    count: 3,
    text: 'أَسْتَغْفِرُ اللَّهَ.',
  );

  static const AzkarItem _allahummaAntasSalam = AzkarItem(
    id: 'allahumma-antas-salam',
    count: 1,
    text: 'اللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ، تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ.',
  );

  static const AzkarItem _laIlahaWahdahu = AzkarItem(
    id: 'la-ilaha-wahdahu',
    count: 1,
    text: 'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ، وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ.',
  );

  static const AzkarItem _allahummaAinni = AzkarItem(
    id: 'allahumma-ainni',
    count: 1,
    text: 'اللَّهُمَّ أَعِنِّي عَلَى ذِكْرِكَ وَشُكْرِكَ وَحُسْنِ عِبَادَتِكَ.',
  );

  static const AzkarItem _subhanAllahWaBihamdihi10 = AzkarItem(
    id: 'subhan-allah-wa-bihamdihi-10',
    count: 10,
    text: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ.',
  );

  static const List<AzkarItem> morning = [
    _asbahna,
    _bikaAsbahna,
    _sayyidAlIstighfar,
    _ayatAlKursi,
    _surahIkhlas,
    _surahFalaq,
    _surahNas,
    _bismillah,
    _raditu,
    _hasbiyallah,
    _subhanAllah,
  ];

  static const List<AzkarItem> evening = [
    _amsayna,
    _bikaAmsayna,
    _sayyidAlIstighfar,
    _ayatAlKursi,
    _surahIkhlas,
    _surahFalaq,
    _surahNas,
    _bismillah,
    _raditu,
    _hasbiyallah,
    _a3udhu,
    _subhanAllah,
  ];

  static const List<AzkarItem> sleep = [
    _bismikaAllahumma,
    _ayatAlKursi,
    _surahIkhlas,
    _surahFalaq,
    _surahNas,
    _allahummaAslamtu,
    _subhanAllah33,
    _alhamdulillah33,
    _allahuAkbar34,
    _allahummaQini,
  ];

  static const List<AzkarItem> prayer = [
    _astaghfirullah3,
    _allahummaAntasSalam,
    _ayatAlKursi,
    _subhanAllah33,
    _alhamdulillah33,
    _allahuAkbar34,
    _laIlahaWahdahu,
    _allahummaAinni,
    _subhanAllahWaBihamdihi10,
  ];

  static List<AzkarItem> forType(AzkarType type) {
    return switch (type) {
      AzkarType.morning => morning,
      AzkarType.evening => evening,
      AzkarType.sleep => sleep,
      AzkarType.prayer => prayer,
    };
  }
}
