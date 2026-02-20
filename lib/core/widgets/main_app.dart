import 'package:ai_max/core/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

// ===== SCREENS =====
import '../../modules/home/home_screen.dart';
import '../../modules/explore/explore_screen.dart';
import '../../modules/ai/ai_screen.dart';
import '../../modules/generation/generation_screen.dart';
import '../../modules/profile/profile_screen.dart';

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int currentIndex = 0;
  int generationInitialTab = 1; // GenerationScreen uchun default tab

  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    double sy(double v) => v;

    // ===== PAGES LIST =====
    final List<Widget> pages = [
      HomeScreen(
        onOpenGenerationTab: (index, initialTab) {
          setState(() {
            currentIndex = index; // 3 = GenerationScreen
            generationInitialTab = initialTab;
          });
        },
      ),
      const ExploreScreen(),
      AiScreen(),
      GenerationScreen(initialTab: generationInitialTab),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          // ===== ACTIVE PAGE =====
          IndexedStack(
            index: currentIndex,
            children: pages,
          ),

          // ===== BOTTOM NAV =====
          bottomNavBar(
            sw,
            sy,
            ValueNotifier(currentIndex),
            (index) {
              if (index == currentIndex) return;
              setState(() => currentIndex = index);
            },
          ),
        ],
      ),
    );
  }
}