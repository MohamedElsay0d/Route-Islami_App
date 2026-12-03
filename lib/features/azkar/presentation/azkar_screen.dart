import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/core/theme/app_text_styles.dart';
import 'package:islami_app/features/azkar/data/azkar_data.dart';
import 'package:islami_app/features/azkar/model/azkar_item.dart';
import 'package:islami_app/features/azkar/model/azkar_type.dart';

class AzkarScreen extends StatefulWidget {
  const AzkarScreen({super.key, required this.type});

  final AzkarType type;

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  late AzkarType _type = widget.type;

  // بتفضل محفوظة طول ما التطبيق شغال، حتى لو خرجت من الصفحة ورجعت.
  static final Map<AzkarType, Map<String, int>> _counters = {
    for (final type in AzkarType.values) type: <String, int>{},
  };

  List<AzkarItem> get _items => AzkarData.forType(_type);

  Map<String, int> get _currentCounters => _counters[_type]!;

  int _doneFor(AzkarItem item) {
    final done = _currentCounters[item.id] ?? 0;
    return done > item.count ? item.count : done;
  }

  int get _completedCount =>
      _items.where((item) => _doneFor(item) >= item.count).length;

  double get _progress =>
      _items.isEmpty ? 0 : _completedCount / _items.length;

  void _selectType(AzkarType type) {
    if (type == _type) return;
    setState(() => _type = type);
  }

  void _increment(AzkarItem item) {
    final done = _doneFor(item);

    if (done >= item.count) return;

    setState(() => _currentCounters[item.id] = done + 1);

    if (done + 1 >= item.count) {
      HapticFeedback.mediumImpact();
    } else {
      HapticFeedback.selectionClick();
    }
  }

  void _reset() {
    if (_currentCounters.isEmpty) return;

    setState(_currentCounters.clear);

    _showMessage('تم تصفير عدّاد ${_type.arabicTitle}');
  }

  Future<void> _copy(AzkarItem item) async {
    await Clipboard.setData(ClipboardData(text: item.text));

    if (!mounted) return;

    _showMessage('تم نسخ الذكر');
  }

  void _showMessage(String message) {
    final messenger = ScaffoldMessenger.of(context);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTextStyles.fontFamily,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF241D12),
            ),
          ),
          duration: const Duration(milliseconds: 1400),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.primary,
          margin: EdgeInsets.symmetric(horizontal: 40.w, vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;

    return Scaffold(
      backgroundColor: const Color(0xFF0F0E0B),
      body: Stack(
        children: [
          const Positioned.fill(child: _AzkarBackground()),
          SafeArea(
            child: Column(
              children: [
                _TopBar(onBack: () => context.pop(), onReset: _reset),
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 28.h),
                    children: [
                      _AzkarHero(
                        type: _type,
                        completed: _completedCount,
                        total: items.length,
                        progress: _progress,
                      ),
                      SizedBox(height: 16.h),
                      _TypeSwitch(type: _type, onChanged: _selectType),
                      SizedBox(height: 20.h),
                      const _ListHeader(),
                      SizedBox(height: 10.h),
                      for (var i = 0; i < items.length; i++) ...[
                        _AzkarTile(
                          index: i + 1,
                          item: items[i],
                          done: _doneFor(items[i]),
                          onTap: () => _increment(items[i]),
                          onCopy: () => _copy(items[i]),
                        ),
                        SizedBox(height: 10.h),
                      ],
                      SizedBox(height: 6.h),
                      Text(
                        'اللهم اجعلنا من الذاكرين الشاكرين',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: AppTextStyles.fontFamily,
                          fontSize: 12.sp,
                          color: AppColors.primary.withValues(alpha: 0.55),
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
  }
}

class _AzkarBackground extends StatelessWidget {
  const _AzkarBackground();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF221D14), Color(0xFF0F0E0B)],
        ),
      ),
      child: Stack(
        children: [
          Align(
            alignment: const Alignment(0.95, -0.9),
            child: _Glow(size: 240.w, opacity: 0.16),
          ),
          Align(
            alignment: const Alignment(-1.05, 0.35),
            child: _Glow(size: 200.w, opacity: 0.08),
          ),
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.size, required this.opacity});

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            AppColors.primary.withValues(alpha: opacity),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onBack, required this.onReset});

  final VoidCallback onBack;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(14.w, 6.h, 14.w, 6.h),
      child: Row(
        children: [
          _CircleButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onTap: onBack,
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'الأذكار',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  'Azkar',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: 9.sp,
                    letterSpacing: 3,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary.withValues(alpha: 0.55),
                  ),
                ),
              ],
            ),
          ),
          _CircleButton(
            icon: Icons.restart_alt_rounded,
            onTap: onReset,
          ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.05),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Icon(icon, color: AppColors.primary, size: 18.sp),
      ),
    );
  }
}

class _AzkarHero extends StatelessWidget {
  const _AzkarHero({
    required this.type,
    required this.completed,
    required this.total,
    required this.progress,
  });

  final AzkarType type;
  final int completed;
  final int total;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).round();

    return Container(
      padding: EdgeInsets.fromLTRB(18.w, 16.h, 12.w, 16.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26.r),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF322816), Color(0xFF191610)],
        ),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.32),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 18.r,
            offset: Offset(0, 10.h),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(type.icon, size: 14.sp, color: AppColors.primary),
                    SizedBox(width: 6.w),
                    Text(
                      type.title,
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: 10.sp,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  type.arabicTitle,
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: 25.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                    height: 1.25,
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  type.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: 11.sp,
                    color: const Color(0xFFCDC4B4),
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 14.h),
                Row(
                  children: [
                    Text(
                      '$completed / $total',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFF4EBDD),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$percent%',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: Container(
                    height: 6.h,
                    color: Colors.white.withValues(alpha: 0.08),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: progress.clamp(0.0, 1.0),
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.primaryDark, AppColors.primary],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Image.asset(
            type.imagePath,
            width: 118.w,
            height: 118.w,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}

class _TypeSwitch extends StatelessWidget {
  const _TypeSwitch({required this.type, required this.onChanged});

  final AzkarType type;
  final ValueChanged<AzkarType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1813),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.16),
        ),
      ),
      child: Row(
        children: [
          for (final option in AzkarType.values)
            Expanded(
              child: _TypeButton(
                type: option,
                selected: option == type,
                onTap: () => onChanged(option),
              ),
            ),
        ],
      ),
    );
  }
}

class _TypeButton extends StatelessWidget {
  const _TypeButton({
    required this.type,
    required this.selected,
    required this.onTap,
  });

  final AzkarType type;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          gradient: selected
              ? const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                )
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              type.icon,
              size: 15.sp,
              color: selected
                  ? const Color(0xFF2C2418)
                  : AppColors.primary.withValues(alpha: 0.65),
            ),
            SizedBox(width: 6.w),
            Text(
              type == AzkarType.morning ? 'الصباح' : 'المساء',
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: selected
                    ? const Color(0xFF2C2418)
                    : AppColors.primary.withValues(alpha: 0.65),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ListHeader extends StatelessWidget {
  const _ListHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4.w,
          height: 17.h,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          'الأذكار',
          style: TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            fontSize: 15.sp,
            fontWeight: FontWeight.w700,
            color: const Color(0xFFF4EBDD),
          ),
        ),
        const Spacer(),
        Text(
          'اضغط على الذكر للتسبيح',
          style: TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            fontSize: 10.sp,
            color: AppColors.primary.withValues(alpha: 0.55),
          ),
        ),
      ],
    );
  }
}

class _AzkarTile extends StatelessWidget {
  const _AzkarTile({
    required this.index,
    required this.item,
    required this.done,
    required this.onTap,
    required this.onCopy,
  });

  final int index;
  final AzkarItem item;
  final int done;
  final VoidCallback onTap;
  final VoidCallback onCopy;

  bool get _isDone => done >= item.count;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 14.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: _isDone
                ? [
                    AppColors.primary.withValues(alpha: 0.18),
                    const Color(0xFF201C14),
                  ]
                : const [Color(0xFF211D16), Color(0xFF181510)],
          ),
          border: Border.all(
            color: _isDone
                ? AppColors.primary.withValues(alpha: 0.7)
                : AppColors.primary.withValues(alpha: 0.14),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  width: 26.w,
                  height: 26.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isDone
                        ? AppColors.primary
                        : AppColors.primary.withValues(alpha: 0.1),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.5),
                    ),
                  ),
                  child: _isDone
                      ? Icon(
                          Icons.check_rounded,
                          size: 15.sp,
                          color: const Color(0xFF2C2418),
                        )
                      : Text(
                          '$index',
                          style: TextStyle(
                            fontFamily: AppTextStyles.fontFamily,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                ),
                const Spacer(),
                _CounterChip(done: done, total: item.count, isDone: _isDone),
                SizedBox(width: 4.w),
                GestureDetector(
                  onTap: onCopy,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: EdgeInsets.all(6.w),
                    child: Icon(
                      Icons.copy_rounded,
                      size: 17.sp,
                      color: AppColors.primary.withValues(alpha: 0.6),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Text(
                item.text,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: AppTextStyles.fontFamily,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: _isDone
                      ? const Color(0xFFBDB3A2)
                      : const Color(0xFFF4EBDD),
                  height: 1.95,
                ),
              ),
            ),
            if (item.count > 1) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Container(
                  height: 3.h,
                  color: Colors.white.withValues(alpha: 0.06),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerRight,
                    widthFactor: (done / item.count).clamp(0.0, 1.0),
                    child: Container(
                      color: _isDone
                          ? AppColors.primary
                          : AppColors.primary.withValues(alpha: 0.7),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CounterChip extends StatelessWidget {
  const _CounterChip({
    required this.done,
    required this.total,
    required this.isDone,
  });

  final int done;
  final int total;
  final bool isDone;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isDone
            ? AppColors.primary
            : AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: isDone ? 1 : 0.25),
        ),
      ),
      child: Text(
        isDone ? 'تم' : '$done / $total',
        style: TextStyle(
          fontFamily: AppTextStyles.fontFamily,
          fontSize: 11.sp,
          fontWeight: FontWeight.w700,
          color: isDone ? const Color(0xFF2C2418) : AppColors.primary,
        ),
      ),
    );
  }
}
