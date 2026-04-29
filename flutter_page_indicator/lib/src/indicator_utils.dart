import 'package:flutter/material.dart';

class PageNotifier extends ValueNotifier<double> {
  PageNotifier(PageController controller)
      : super(controller.initialPage.toDouble()) {
    controller.addListener(() {
      value = controller.page ?? controller.initialPage.toDouble();
    });
  }
}