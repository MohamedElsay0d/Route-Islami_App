import 'package:islami_app/features/quran/model/sura_model.dart';
import 'package:qcf_quran_plus/qcf_quran_plus.dart';

class QuranRepo {
  Future<List<SuraModel>> getSuras() async {
    return List<SuraModel>.generate(114, (index) {
      final number = index + 1;

      return SuraModel(
        number: number,
        arabicName: getSurahNameArabic(number),
        ayahCount: getVerseCount(number),
        startPage: getPageNumber(number, 1),
        revelationPlace: getPlaceOfRevelation(number) == 'Makkah'
            ? 'مكية'
            : 'مدنية',
      );
    }, growable: false);
  }
}
