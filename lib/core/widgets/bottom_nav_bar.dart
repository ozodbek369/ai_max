import 'package:flutter/material.dart';

/// Bottom Navigation Bar widget
Widget bottomNavBar(
  double sw,
  double Function(double) sy,
  ValueNotifier<int> currentIndex,
  Function(int) onTap,
) {
  final List<Map<String, dynamic>> navItems = [
    {"icon": "assets/icons/home.png", "label": "Home"},
    {"icon": "assets/icons/explore.png", "label": "Explore"},
    {"icon": "assets/icons/ai.png", "label": "AI"},
    {"icon": "assets/icons/generate.png", "label": "Generation"},
    {"icon": "assets/icons/profile.png", "label": "Profile"},
  ];

  return Positioned(
    bottom: 0,
    left: 0,
    right: 0,
    child: ValueListenableBuilder<int>(
      valueListenable: currentIndex,
      builder: (context, value, _) {
        return CustomPaint(
          painter: const GradientBorderPainter(radius: 15, strokeWidth: 1),
          child: Container(
            width: sw,
            height: sy(70),
            decoration: const BoxDecoration(
              color: Color(0xFF0E101C),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(navItems.length, (index) {
                final isSelected = value == index;
                final color =
                    isSelected ? Colors.white : const Color(0xFF94978F);

                return GestureDetector(
                  onTap: () {
                    if (value == index) return;
                    onTap(index); // faqat index uzatiladi
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        navItems[index]["icon"],
                        width: sw * 0.062 < 24 ? 24 : sw * 0.062,
                        height: sy(25) < 25 ? 25 : sy(25),
                        color: color,
                      ),
                      SizedBox(height: sy(4)),
                      Text(
                        navItems[index]["label"],
                        style: TextStyle(
                          fontFamily: 'Alexandria',
                          fontSize: sy(10) < 10 ? 10 : sy(10),
                          fontWeight: FontWeight.w400,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        );
      },
    ),
  );
}

/// Gradient border painter (o‘zgarmaydi)
class GradientBorderPainter extends CustomPainter {
  final double radius;
  final double strokeWidth;

  const GradientBorderPainter({
    required this.radius,
    this.strokeWidth = 1,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));

    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFFFF2CF7),
          Color(0xFFFB047B),
          Color(0xFFFF7EBC),
          Color(0xFFFFFFFF),
          Color(0xFF49FFE9),
          Color(0xFF130EFF),
        ],
        stops: [0, 0.16, 0.43, 0.82, 0.85, 1.0],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}