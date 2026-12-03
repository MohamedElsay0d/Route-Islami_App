import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:islami_app/app/router.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/core/theme/app_text_styles.dart';
import 'package:islami_app/features/azkar/model/azkar_type.dart';

class AzkarSection extends StatelessWidget {
  const AzkarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الأذكار',
            style: AppTextStyles.titleMedium.copyWith(color: AppColors.white),
          ),
          SizedBox(height: 10.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildCard(context, AzkarType.morning)),
              SizedBox(width: 12.w),
              Expanded(child: _buildCard(context, AzkarType.evening)),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildCard(context, AzkarType.sleep)),
              SizedBox(width: 12.w),
              Expanded(child: _buildCard(context, AzkarType.prayer)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, AzkarType type) {
    return _AzkarCard(
      type: type,
      onTap: () => context.push(AppRoutes.azkarType(type)),
    );
  }
}

class _AzkarCard extends StatelessWidget {
  const _AzkarCard({required this.type, required this.onTap});

  final AzkarType type;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 0.95,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.black.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.9),
              width: 1.2,
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(8.w, 12.h, 8.w, 0),
                  child: type.imagePath != null
                      ? Image.asset(type.imagePath!, fit: BoxFit.contain)
                      : Center(
                          child: Icon(
                            type.icon,
                            size: 48.sp,
                            color: AppColors.primary,
                          ),
                        ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(8.w, 0, 8.w, 12.h),
                child: Text(
                  type.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
