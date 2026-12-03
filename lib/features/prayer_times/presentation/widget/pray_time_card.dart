import 'package:flutter/material.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/core/theme/app_text_styles.dart';
import 'package:islami_app/features/prayer_times/model/prayer_time_model.dart';
import 'package:islami_app/features/prayer_times/presentation/widget/prayer_carousel.dart';

class PrayTimeCard extends StatelessWidget {
  const PrayTimeCard({
    super.key,
    required this.model,
    required this.nextPrayerName,
    required this.nextPrayerIsTomorrow,
    required this.countdown,
    required this.isMuted,
    required this.onToggleMute,
  });

  final PrayerTimesModel model;
  final String? nextPrayerName;
  final bool nextPrayerIsTomorrow;
  final String countdown;
  final bool isMuted;
  final VoidCallback onToggleMute;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.227,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;
          final bodyTop = h * 0.375;
          final bodyPadding = w * 0.03;

          return CustomPaint(
            painter: const _PrayTimeCardPainter(),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned(
                  top: h * 0.15,
                  left: w * 0.09,
                  child: _DateText(
                    text: _twoLineDate(model.gregorianDate),
                    align: TextAlign.left,
                    fontSize: w * 0.045,
                  ),
                ),
                Positioned(
                  top: h * 0.15,
                  right: w * 0.09,
                  child: _DateText(
                    text: _twoLineDate(model.hijriDate),
                    align: TextAlign.right,
                    fontSize: w * 0.045,
                  ),
                ),
                Positioned(
                  top: h * 0.04,
                  left: w * 0.32,
                  right: w * 0.32,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'مواقيت الصلاة',
                        style: TextStyle(
                          fontFamily: AppTextStyles.fontFamily,
                          fontSize: w * 0.064,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF2C2418),
                          height: 1.1,
                        ),
                      ),
                      SizedBox(height: h * 0.04),
                      Text(
                        model.weekday,
                        style: TextStyle(
                          fontFamily: AppTextStyles.fontFamily,
                          fontSize: w * 0.058,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF2C2418),
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: bodyTop,
                  left: bodyPadding,
                  right: bodyPadding,
                  bottom: h * 0.025,
                  child: Column(
                    children: [
                      Expanded(
                        child: PrayerCarousel(
                          prayers: model.prayers,
                          nextPrayerName: nextPrayerName,
                          nextPrayerIsTomorrow: nextPrayerIsTomorrow,
                          activeWidth: w * 0.315,
                          inactiveWidth: w * 0.21,
                          activeHeight: h * 0.465,
                          inactiveHeight: h * 0.33,
                          gap: w * 0.035,
                        ),
                      ),
                      SizedBox(height: h * 0.005),
                      SizedBox(
                        height: h * 0.12,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'الصلاة القادمة • $countdown',
                              style: TextStyle(
                                fontFamily: AppTextStyles.fontFamily,
                                fontSize: w * 0.048,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF2C2418),
                              ),
                            ),
                            SizedBox(width: 50),
                            GestureDetector(
                              onTap: onToggleMute,
                              behavior: HitTestBehavior.opaque,
                              child: Padding(
                                padding: EdgeInsets.all(w * 0.012),
                                child: Icon(
                                  isMuted
                                      ? Icons.volume_off_rounded
                                      : Icons.volume_up_rounded,
                                  color: const Color(0xFF2C2418),
                                  size: w * 0.076,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

String _twoLineDate(String value) {
  final firstSpace = value.indexOf(' ');

  if (firstSpace <= 0) return value;

  return '${value.substring(0, firstSpace)}\n'
      '${value.substring(firstSpace + 1)}';
}

class _DateText extends StatelessWidget {
  const _DateText({
    required this.text,
    required this.align,
    required this.fontSize,
  });

  final String text;
  final TextAlign align;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: TextStyle(
        fontFamily: AppTextStyles.fontFamily,
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: const Color(0xFFF7EBD2),
        height: 1.3,
      ),
    );
  }
}

class _PrayTimeCardPainter extends CustomPainter {
  const _PrayTimeCardPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final outerRadius = w * 0.075;
    final shoulderTop = h * 0.14;
    final bodyTopEdge = h * 0.375;
    final bodyTopAtTab = h * 0.285;
    final tabWidth = w * 0.36;
    final tabLeft = (w - tabWidth) / 2;
    final tabRight = tabLeft + tabWidth;
    final tabRadius = w * 0.055;
    final fillet = w * 0.065;
    const tabTop = 0.0;

    final shoulderPaint = Paint()..color = const Color(0xFF856B3F);
    final bodyPaint = Paint()..color = AppColors.primary;

    final outer = Path()
      ..moveTo(0, shoulderTop + outerRadius)
      ..quadraticBezierTo(0, shoulderTop, outerRadius, shoulderTop)
      ..lineTo(tabLeft - fillet, shoulderTop)
      ..quadraticBezierTo(tabLeft, shoulderTop, tabLeft, tabTop + tabRadius)
      ..quadraticBezierTo(tabLeft, tabTop, tabLeft + tabRadius, tabTop)
      ..lineTo(tabRight - tabRadius, tabTop)
      ..quadraticBezierTo(tabRight, tabTop, tabRight, tabTop + tabRadius)
      ..quadraticBezierTo(tabRight, shoulderTop, tabRight + fillet, shoulderTop)
      ..lineTo(w - outerRadius, shoulderTop)
      ..quadraticBezierTo(w, shoulderTop, w, shoulderTop + outerRadius)
      ..lineTo(w, h - outerRadius)
      ..quadraticBezierTo(w, h, w - outerRadius, h)
      ..lineTo(outerRadius, h)
      ..quadraticBezierTo(0, h, 0, h - outerRadius)
      ..close();

    canvas.drawPath(outer, shoulderPaint);

    final body = Path()
      ..moveTo(0, bodyTopEdge)
      ..quadraticBezierTo(tabLeft, bodyTopEdge, tabLeft, bodyTopAtTab)
      ..lineTo(tabLeft, tabTop + tabRadius)
      ..quadraticBezierTo(tabLeft, tabTop, tabLeft + tabRadius, tabTop)
      ..lineTo(tabRight - tabRadius, tabTop)
      ..quadraticBezierTo(tabRight, tabTop, tabRight, tabTop + tabRadius)
      ..lineTo(tabRight, bodyTopAtTab)
      ..quadraticBezierTo(tabRight, bodyTopEdge, w, bodyTopEdge)
      ..lineTo(w, h - outerRadius)
      ..quadraticBezierTo(w, h, w - outerRadius, h)
      ..lineTo(outerRadius, h)
      ..quadraticBezierTo(0, h, 0, h - outerRadius)
      ..close();

    canvas.drawPath(body, bodyPaint);
  }

  @override
  bool shouldRepaint(covariant _PrayTimeCardPainter oldDelegate) => false;
}
