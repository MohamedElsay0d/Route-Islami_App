// الحزمة لا تصدّر النص العثماني ولا ودجت البسملة من واجهتها العامة.
// ignore_for_file: implementation_imports
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/core/theme/app_text_styles.dart';
import 'package:islami_app/core/utils/arabic_numbers.dart';
import 'package:islami_app/features/quran/model/sura_model.dart';
import 'package:qcf_quran_plus/qcf_quran_plus.dart';
import 'package:qcf_quran_plus/src/data/quran_data.dart';
import 'package:qcf_quran_plus/src/widgets/bsmallah_widget.dart';

/// يعرض آيات السورة كنصٍ متصل يتدفق كصفحة مصحف، بدل سطرٍ مستقل لكل آية.
class ContinuousQuranView extends StatelessWidget {
  const ContinuousQuranView({super.key, required this.sura});

  final SuraModel sura;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(18.w, 8.h, 18.w, 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SurahHeader(sura: sura),
          if (sura.number != 1 && sura.number != 9) ...[
            SizedBox(height: 4.h),
            BasmallahWidget(sura.number),
          ],
          SizedBox(height: 14.h),
          Text(
            _surahText(),
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.justify,
            style: QuranTextStyles.hafsStyle(
              color: const Color(0xFFF1E8D5),
              fontSize: 23.sp,
              height: 2.0,
            ),
          ),
        ],
      ),
    );
  }

  /// يجمع نص الآيات العثماني (المشفّر لخط hafs) مع أرقام الآيات المزخرفة
  /// المضمّنة أصلًا في نهاية كل آية، في فقرة واحدة متصلة.
  String _surahText() {
    final buffer = StringBuffer();

    for (final ayah in quran) {
      if (ayah['sora'] != sura.number) continue;

      final text = ayah['aya_text_othmanic']
          .toString()
          .replaceAll('\n', ' ')
          .trim();

      if (text.isEmpty) continue;

      if (buffer.isNotEmpty) buffer.write(' ');
      buffer.write(text);
    }

    return buffer.toString();
  }
}

class _SurahHeader extends StatelessWidget {
  const _SurahHeader({required this.sura});

  final SuraModel sura;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22.r),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2A2418), Color(0xFF17140F)],
        ),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.35)),
      ),
      child: Column(
        children: [
          Text(
            sura.arabicName,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTextStyles.fontFamily,
              fontSize: 28.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
              height: 1.3,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            '${sura.revelationPlace} • ${toArabicDigits(sura.ayahCount)} آية • تبدأ من صفحة ${toArabicDigits(sura.startPage)}',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTextStyles.fontFamily,
              fontSize: 12.sp,
              color: AppColors.white.withValues(alpha: 0.6),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
