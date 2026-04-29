import 'package:flutter/material.dart';
import 'indicator_type.dart';
import 'dot_indicator.dart';
import 'worm_indicator.dart';
import 'indicator_utils.dart';

class PageIndicator extends StatelessWidget {
  final PageController controller;
  final int itemCount;
  final IndicatorType type;
  final Axis axis;
  final Color activeColor;
  final Color inactiveColor;
  final double spacing;
  final Duration duration;
  final Function(int index)? onDotClicked;

  const PageIndicator({
    super.key,
    required this.controller,
    required this.itemCount,
    this.type = IndicatorType.dot,
    this.axis = Axis.horizontal,
    this.activeColor = Colors.blue,
    this.inactiveColor = Colors.grey,
    this.spacing = 6,
    this.duration = const Duration(milliseconds: 300),
    this.onDotClicked,
  });

  @override
  Widget build(BuildContext context) {
    final notifier = PageNotifier(controller);

    return ValueListenableBuilder<double>(
      valueListenable: notifier,
      builder: (_, page, __) {
        final children = List.generate(itemCount, (index) {
          Widget indicator;

          switch (type) {
            case IndicatorType.worm:
              indicator = WormIndicator(
                currentPage: page,
                index: index,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
                duration: duration,
                spacing: spacing,
                axis: axis,
              );
              break;

            default:
              indicator = DotIndicator(
                currentPage: page,
                index: index,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
                duration: duration,
                spacing: spacing,
                axis: axis,
              );
          }

          return GestureDetector(
            onTap: () {
              onDotClicked?.call(index);
              controller.animateToPage(
                index,
                duration: duration,
                curve: Curves.easeInOut,
              );
            },
            child: indicator,
          );
        });

        return axis == Axis.horizontal
            ? Row(mainAxisSize: MainAxisSize.min, children: children)
            : Column(mainAxisSize: MainAxisSize.min, children: children);
      },
    );
  }
}