import 'package:flutter/material.dart';
import 'package:flutter_page_indicator/flutter_page_indicator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'page indicator', home: const DemoPage());
  }
}

class DemoPage extends StatefulWidget {
  const DemoPage({super.key});

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  final PageController pageController = PageController();

  @override
  void dispose() {
    pageController.dispose(); // IMPORTANT
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Card(
                margin: const EdgeInsets.all(18),
                child: PageView(
                  controller: pageController,
                  children: [
                    Container(child: Center(child: Text('Page 1'))),
                    Container(child: Center(child: Text('Page 2'))),
                    Container(child: Center(child: Text('Page 3'))),
                    Container(child: Center(child: Text('Page 4'))),
                    Container(child: Center(child: Text('Page 5'))),
                  ],
                ),
              ),
            ),
            PageIndicator(
              controller: pageController,
              itemCount: 5,
              activeColor: Colors.deepOrange,
              axis: Axis.horizontal,
              duration: const Duration(milliseconds: 500),
              spacing: 20,
              inactiveColor: Colors.black,
              onDotClicked: (index) {},
              type: IndicatorType.dot,
            ),
          ],
        ),
      ),
    );
  }
}
