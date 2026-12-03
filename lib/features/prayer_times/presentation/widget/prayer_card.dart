import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/core/theme/app_text_styles.dart';
import 'package:islami_app/features/prayer_times/model/pray_model.dart';

class PrayerCard extends StatelessWidget {
  const PrayerCard({
    super.key,
    required this.prayer,
    required this.isNext,
    required this.width,
    required this.height,
  });

  final PrayerModel prayer;
  final bool isNext;
  final double width;
  final double height;

  static const Color _textColor = Color(0xFFF7EBD2);

  @override
  Widget build(BuildContext context) {
    final time = DateFormat('hh:mm').format(prayer.time);
    final period = prayer.time.hour < 12 ? 'AM' : 'PM';

    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(isNext ? 18.r : 14.r),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isNext
              ? const [Color(0xFF26241E), Color(0xFF86734C)]
              : const [Color(0xFF38342A), Color(0xFF8A7850)],
        ),
        border: Border.all(
          color: isNext
              ? AppColors.primary
              : AppColors.primary.withValues(alpha: 0.65),
          width: isNext ? 1.8 : 1,
        ),
        boxShadow: isNext
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 8.r,
                  offset: Offset(0, 4.h),
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            isNext ? prayer.name.toUpperCase() : prayer.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTextStyles.fontFamily,
              fontSize: (isNext ? 19 : 17).sp,
              fontWeight: FontWeight.w700,
              color: _textColor,
              height: 1.1,
            ),
          ),
          SizedBox(height: 3.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              time,
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: (isNext ? 38 : 30).sp,
                fontWeight: FontWeight.w700,
                color: _textColor,
                height: 1,
              ),
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            period,
            style: TextStyle(
              fontFamily: AppTextStyles.fontFamily,
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
              color: _textColor,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}
