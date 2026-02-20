import 'package:flutter/material.dart';
import '../../core/widgets/bottom_nav_bar.dart';

class AiScreen extends StatefulWidget {
  const AiScreen({super.key});

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  final ValueNotifier<int> currentIndex = ValueNotifier<int>(2); // AI = 2

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    double baseW = 402;
    double baseH = 874;

    double scaleW(double x) => x * size.width / baseW;
    double scaleH(double y) => y * size.height / baseH;

    return Scaffold(
      backgroundColor: const Color(0xFF0E101C),
      body: Stack(
        children: [
          // ===== CONTENT =====
          Positioned(
            top: scaleH(375),
            left: 0,
            right: 0,
            child: Text(
              "Coming soon...",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "Alexandria",
                fontWeight: FontWeight.w500,
                fontSize: scaleH(15),
                color: const Color(0xFF94978F),
              ),
            ),
          ),

          Positioned(
            top: scaleH(425),
            left: (size.width / 2) - scaleW(25),
            child: Image.asset(
              "assets/icons/hour.png",
              width: scaleW(24),
              height: scaleH(24),
            ),
          ),
          Positioned(
            top: scaleH(425),
            left: (size.width / 2) + scaleW(5),
            child: Image.asset(
              "assets/icons/plant.png",
              width: scaleW(24),
              height: scaleH(24),
            ),
          ),

          // ===== BOTTOM NAV (faqat index) =====
          bottomNavBar(
            size.width,
            scaleH,
            currentIndex,
            (index) {
              currentIndex.value = index;
              // ❌ bu yerda NAVIGATOR YO‘Q
            },
          ),
        ],
      ),
    );
  }
}