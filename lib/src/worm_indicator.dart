import 'package:flutter/material.dart';

class WormIndicator extends StatelessWidget {
  final double currentPage;
  final int index;
  final Color activeColor;
  final Color inactiveColor;
  final Duration duration;
  final double spacing;
  final Axis axis;

  const WormIndicator({
    super.key,
    required this.currentPage,
    required this.index,
    required this.activeColor,
    required this.inactiveColor,
    required this.duration,
    required this.spacing,
    required this.axis,
  });

  @override
  Widget build(BuildContext context) {
    final distance = (currentPage - index).abs();
    final width = 8 + (1 - distance.clamp(0.0, 1.0).toDouble()) * 16;

    return AnimatedContainer(
      duration: duration,
      margin: EdgeInsets.symmetric(
        horizontal: axis == Axis.horizontal ? spacing / 2 : 0,
        vertical: axis == Axis.vertical ? spacing / 2 : 0,
      ),
      width: width,
      height: 8,
      decoration: BoxDecoration(
        color: currentPage.round() == index ? activeColor : inactiveColor,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
