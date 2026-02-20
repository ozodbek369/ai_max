import 'package:flutter/material.dart';

/// ==============================
/// NEON COLORS (Gradient va shadowlar uchun)
/// ==============================
class NeonColors {
  static const Color stroke1 = Color(0xFFFF2CF7);
  static const Color stroke2 = Color(0xFFFB047B);
  static const Color stroke3 = Color(0xFFFF7EBC);
  static const Color stroke4 = Color(0x00FFFFFF);
  static const Color stroke5 = Color(0xFF49FFE9);
  static const Color stroke6 = Color(0xFF130EFF);

  static const Color shadowTopRight = Color(0x4DF8003B);
  static const Color shadowBottomLeft = Color(0x4D0038FF);

  static const Color innerFill = Color(0xFF0E101C);
}

/// ==============================
/// GRADIENT TEXT
/// ==============================
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;

  const GradientText({
    super.key,
    required this.text,
    required this.style,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          gradient.createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
      child: Text(
        text,
        style: style.copyWith(color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}

/// ==============================
/// NEON STROKE CONTAINER (Video box yoki boshqa joylar uchun)
/// ==============================
class NeonStrokeContainer extends StatelessWidget {
  final double width;
  final double height;
  final double radius;
  final Widget child;
  final double strokeWidth;

  const NeonStrokeContainer({
    super.key,
    required this.width,
    required this.height,
    required this.radius,
    required this.child,
    this.strokeWidth = 2.0, 
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _NeonStrokePainter(radius: radius, strokeWidth: strokeWidth),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: child,
      ),
    );
  }
}

class _NeonStrokePainter extends CustomPainter {
  final double radius;
  final double strokeWidth;

  _NeonStrokePainter({required this.radius, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: const [
        NeonColors.stroke1,
        NeonColors.stroke2,
        NeonColors.stroke3,
        NeonColors.stroke4,
        NeonColors.stroke5,
        NeonColors.stroke6,
      ],
      stops: const [0.0, 0.20, 0.37, 0.58, 0.73, 1.0],
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// ==============================
/// NEON BUTTON
/// ==============================
class NeonButton extends StatelessWidget {
  final String text;
  final double textsize;
  final IconData? icon;
  final Widget? iconWidget;
  final String? iconAsset;
  final VoidCallback onTap;
  final double radius;
  final double iconSize;

  const NeonButton({
    super.key,
    required this.text,
    this.textsize = 16,
    this.icon,
    this.iconWidget,
    this.iconAsset,
    required this.onTap,
    required this.radius,
    this.iconSize = 25, required String fontFamily, required FontWeight fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _NeonPainter(radius: radius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          height: 75,
          decoration: BoxDecoration(
            color: NeonColors.innerFill,
            borderRadius: BorderRadius.circular(radius),
            boxShadow: const [
              BoxShadow(
                color: NeonColors.shadowTopRight,
                offset: Offset(5, -5),
                blurRadius: 25,
              ),
              BoxShadow(
                color: NeonColors.shadowBottomLeft,
                offset: Offset(-5, 5),
                blurRadius: 25,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (iconAsset != null)
                Image.asset(
                  iconAsset!,
                  width: iconSize + 4,
                  height: iconSize + 4,
                ),
              if (icon != null) Icon(icon, color: Colors.white, size: iconSize),
              if (iconWidget != null) iconWidget!,
              const SizedBox(width: 12),
              Text(
                text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: textsize,
                  fontFamily: "Alexandria",
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NeonPainter extends CustomPainter {
  final double radius;

  _NeonPainter({required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: const [
        NeonColors.stroke1,
        NeonColors.stroke2,
        NeonColors.stroke3,
        NeonColors.stroke4,
        NeonColors.stroke5,
        NeonColors.stroke6,
      ],
      stops: const [0.0, 0.20, 0.37, 0.58, 0.73, 1.0],
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;

    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}