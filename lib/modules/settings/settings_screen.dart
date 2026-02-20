import 'package:ai_max/modules/auth/auth_screen.dart';
import 'package:ai_max/modules/privacy/privacy_terms_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  final double baseWidth = 402;
  final double baseHeight = 874;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sw = size.width;
    final sh = size.height;

    double scaleW(double w) => w * sw / baseWidth;
    double scaleH(double h) => h * sh / baseHeight;

    final LinearGradient linearGradient = const LinearGradient(
      colors: [
        Color(0xFFFF2CF7),
        Color(0xFFFB047B),
        Color(0xFFFF7EBC),
        Color(0xFFFFFFFF),
        Color(0xFF49FFE9),
        Color(0xFF130EFF),
      ],
      stops: [0, 0.2, 0.37, 0.58, 0.73, 1.0],
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0E101C),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: scaleW(10),
            vertical: scaleH(10),
          ),
          child: Column(
            children: [
              /// ================= TOP BAR =================
              Stack(
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: ShaderMask(
                      shaderCallback: (bounds) {
                        return const LinearGradient(
                          colors: [Color(0xFFFFFFFF), Color(0xFF999999)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ).createShader(bounds);
                      },
                      child: Text(
                        "Settings",
                        style: TextStyle(
                          fontFamily: 'Alexandria',
                          fontSize: scaleW(20),
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: scaleW(10),
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Image.asset(
                        "assets/icons/back.png",
                        width: scaleW(24),
                        height: scaleH(24),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: scaleH(20)),

              /// ================= GRADIENT LINE =================
              Container(
                width: scaleW(402),
                height: 3,
                decoration: BoxDecoration(gradient: linearGradient),
              ),

              SizedBox(height: scaleH(20)),

              /// ================= PRIVACY =================
              _strokeButton(
                width: sw - scaleW(20),
                height: scaleH(50),
                text: "Privacy Policy and Terms & Conditions",
                icon: "assets/icons/document.png",
                iconWidth: 20,
                iconHeight: 20,
                gradient: linearGradient,
                onTap: () => Get.to(() => const PrivacyTermsScreen()),
              ),

              SizedBox(height: scaleH(20)),

              /// ================= SUPPORT =================
              _strokeButton(
                width: sw - scaleW(20),
                height: scaleH(50),
                text: "Contact Us / Support",
                icon: "assets/icons/help.png",
                iconWidth: 20,
                iconHeight: 20,
                gradient: linearGradient,
                onTap: () async {
                  final url = Uri.parse("https://t.me/your_support_link");
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
              ),

              SizedBox(height: scaleH(20)),

              /// ================= RATE US =================
              _strokeButton(
                width: sw - scaleW(20),
                height: scaleH(50),
                text: "Rate Us",
                icon: "assets/icons/rate.png",
                iconWidth: 20,
                iconHeight: 20,
                gradient: linearGradient,
                onTap: () async {
                  final url = Uri.parse("https://play.google.com/store");
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
              ),

              SizedBox(height: scaleH(20)),

              /// ================= VERSION (UI ONLY) =================
              _strokeButton(
                width: sw - scaleW(20),
                height: scaleH(50),
                text: "Version 1.0.0",
                icon: "assets/icons/appversion.png",
                iconWidth: 20,
                iconHeight: 20,
                gradient: linearGradient,
                onTap: null,
              ),

              SizedBox(height: scaleH(20)),

              /// ================= FOLLOW =================
              Row(
                children: [
                  _strokeButton(
                    width: (sw - scaleW(30)) / 2,
                    height: scaleH(50),
                    text: "Follow",
                    icon: "assets/icons/telegram.png",
                    iconWidth: 20,
                    iconHeight: 20,
                    gradient: linearGradient,
                    onTap: () async {
                      final url = Uri.parse("https://t.me/your_channel");
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url);
                      }
                    },
                  ),
                  SizedBox(width: scaleW(10)),
                  _strokeButton(
                    width: (sw - scaleW(30)) / 2,
                    height: scaleH(50),
                    text: "Follow",
                    icon: "assets/icons/instagram.png",
                    iconWidth: 20,
                    iconHeight: 20,
                    gradient: linearGradient,
                    onTap: () async {
                      final url =
                          Uri.parse("https://instagram.com/your_profile");
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url);
                      }
                    },
                  ),
                ],
              ),

              SizedBox(height: scaleH(40)),

              /// ================= LOG OUT =================
              SizedBox(height: scaleH(20)), // <- bu privacy/support/rate tugmalaridan keyin Log Out uchun tepada joy
_strokeButton(
  width: sw - scaleW(20),
  height: scaleH(50),
  text: "Log Out",
  gradient: linearGradient,
  onTap: () {
    // Navigator.pop(context); <- o‘rniga auth screen ga yo‘naltirish
    Get.offAll(() => const AuthScreen()); 
  },
),

              SizedBox(height: scaleH(20)),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= STROKE BUTTON =================
  Widget _strokeButton({
    required double width,
    required double height,
    required String text,
    String? icon,
    double iconWidth = 20,
    double iconHeight = 20,
    VoidCallback? onTap,
    required LinearGradient gradient,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: const Color(0xFF0E101C),
          borderRadius: BorderRadius.circular(height / 2),
        ),
        child: CustomPaint(
          painter: _StrokePainter(gradient),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  text,
                  style: const TextStyle(
                    fontFamily: 'Alexandria',
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                if (icon != null) ...[
                  const SizedBox(width: 5),
                  Image.asset(icon, width: iconWidth, height: iconHeight),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ================= STROKE PAINTER =================
class _StrokePainter extends CustomPainter {
  final LinearGradient gradient;
  _StrokePainter(this.gradient);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect =
        RRect.fromRectAndRadius(rect, Radius.circular(size.height / 2));
    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}