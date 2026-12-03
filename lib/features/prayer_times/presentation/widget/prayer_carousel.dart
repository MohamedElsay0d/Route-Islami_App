import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:islami_app/features/prayer_times/model/pray_model.dart';
import 'package:islami_app/features/prayer_times/presentation/widget/prayer_card.dart';

class PrayerCarousel extends StatefulWidget {
  const PrayerCarousel({
    super.key,
    required this.prayers,
    required this.nextPrayerName,
    required this.nextPrayerIsTomorrow,
    required this.activeWidth,
    required this.inactiveWidth,
    required this.activeHeight,
    required this.inactiveHeight,
    required this.gap,
  });

  final List<PrayerModel> prayers;
  final String? nextPrayerName;
  final bool nextPrayerIsTomorrow;
  final double activeWidth;
  final double inactiveWidth;
  final double activeHeight;
  final double inactiveHeight;
  final double gap;

  @override
  State<PrayerCarousel> createState() => _PrayerCarouselState();
}

class _PrayerCarouselState extends State<PrayerCarousel> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _cardKeys = [];
  int? _lastNextIndex;

  @override
  void initState() {
    super.initState();
    _fillKeys();
    _lastNextIndex = _nextIndex;
    _scheduleScroll(animate: false);
  }

  @override
  void didUpdateWidget(covariant PrayerCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.prayers.length != widget.prayers.length) {
      _fillKeys();
    }

    final nextIndex = _nextIndex;

    if (nextIndex != _lastNextIndex) {
      _lastNextIndex = nextIndex;
      _scheduleScroll(animate: true);
    }
  }

  void _fillKeys() {
    _cardKeys
      ..clear()
      ..addAll(List.generate(widget.prayers.length, (_) => GlobalKey()));
  }

  int get _nextIndex {
    // الصلاة الجاية بكرة (بعد العشاء): مفيش كارت من كروت النهارده يتعلّم.
    if (widget.nextPrayerIsTomorrow) return -1;

    final name = widget.nextPrayerName;

    if (name == null || widget.prayers.isEmpty) return 0;

    final index = widget.prayers.indexWhere((prayer) => prayer.name == name);
    return index < 0 ? 0 : index;
  }

  void _scheduleScroll({required bool animate}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final index = _lastNextIndex;

      if (index == null || index < 0 || index >= _cardKeys.length) return;

      final targetContext = _cardKeys[index].currentContext;

      if (targetContext == null) return;

      Scrollable.ensureVisible(
        targetContext,
        alignment: 0.5,
        duration: animate ? const Duration(milliseconds: 350) : Duration.zero,
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nextIndex = _nextIndex;

    return LayoutBuilder(
      builder: (context, constraints) {
        final sidePadding = math.max(
          0.0,
          (constraints.maxWidth - widget.activeWidth) / 2,
        );
        final viewportHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : widget.activeHeight;

        return SingleChildScrollView(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: sidePadding),
          child: SizedBox(
            height: viewportHeight,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                for (var i = 0; i < widget.prayers.length; i++) ...[
                  if (i > 0) SizedBox(width: widget.gap),
                  PrayerCard(
                    key: _cardKeys[i],
                    prayer: widget.prayers[i],
                    isNext: i == nextIndex,
                    width: i == nextIndex
                        ? widget.activeWidth
                        : widget.inactiveWidth,
                    height: i == nextIndex
                        ? widget.activeHeight
                        : widget.inactiveHeight,
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
