import 'package:flutter/material.dart';

class TimelineController {
  final ScrollController scrollController = ScrollController();

  /// index checkpoint aktif (biasanya terakhir)
  final int activeIndex;

  /// lebar item node + garis
  final double itemWidth;

  TimelineController({
    required this.activeIndex,
    this.itemWidth = 120,
  });

  void scrollToActive() {
    if (!scrollController.hasClients) return;

    final offset = activeIndex * itemWidth;
    scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
    );
  }

  void dispose() {
    scrollController.dispose();
  }
}
