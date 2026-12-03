import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/features/prayer_times/presentation/prayer_times_controller.dart';
import 'package:islami_app/features/prayer_times/presentation/widget/azkar_section.dart';
import 'package:islami_app/features/prayer_times/presentation/widget/pray_time_card.dart';
import 'package:provider/provider.dart';

class PrayerTimesTab extends StatelessWidget {
  const PrayerTimesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<PrayerTimesController>();
    final model = controller.today;

    if (model == null) {
      if (controller.isLoading) {
        return const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        );
      }

      return Center(
        child: Text(
          controller.error ?? 'لا توجد مواقيت صلاة متاحة حاليًا.',
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.white),
        ),
      );
    }

    final duration = controller.remaining;
    final countdown =
        '${duration.inHours.toString().padLeft(2, '0')}:'
        '${(duration.inMinutes % 60).toString().padLeft(2, '0')}';

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(12.w, 6.h, 12.w, 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PrayTimeCard(
            model: model,
            nextPrayerName: controller.nextPrayer?.name,
            nextPrayerIsTomorrow: controller.nextPrayerIsTomorrow,
            countdown: countdown,
            isMuted: controller.isMuted,
            onToggleMute: controller.toggleMute,
          ),
          SizedBox(height: 18.h),
          const AzkarSection(),
        ],
      ),
    );
  }
}
