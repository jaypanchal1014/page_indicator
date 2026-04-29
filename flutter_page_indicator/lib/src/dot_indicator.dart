import 'package:flutter/material.dart';

class DotIndicator extends StatelessWidget {
  final double currentPage;
  final int index;
  final Color activeColor;
  final Color inactiveColor;
  final Duration duration;
  final double spacing;
  final Axis axis;

  const DotIndicator({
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
    final isActive = currentPage.round() == index;

    return AnimatedContainer(
      duration: duration,
      margin: EdgeInsets.symmetric(
        horizontal: axis == Axis.horizontal ? spacing / 2 : 0,
        vertical: axis == Axis.vertical ? spacing / 2 : 0,
      ),
      width: isActive ? 14 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? activeColor : inactiveColor,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}