import 'package:flutter/material.dart';
import 'package:trogon_learning/features/dashboard/view/dashboard_screen.dart';

import 'widgets/bottom_navigation_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController _pageController;
  final ValueNotifier<int> _currentIndex = ValueNotifier(0);

  @override
  void initState() {
    _pageController = PageController();
    super.initState();
  }

  void _onNavChanged(int index) {
    _currentIndex.value = index;
    _pageController.jumpToPage(index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _currentIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          _currentIndex.value = index;
        },
        children: const [
          DashboardScreen(),
        ],
      ),
      bottomNavigationBar: ValueListenableBuilder<int>(
        valueListenable: _currentIndex,
        builder: (_, index, __) {
          return CustomBottomNavigationBar(
            currentIndex: index,
            onChange: _onNavChanged,
          );
        },
      ),
    );
  }
}
