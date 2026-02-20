import 'package:ai_max/modules/auth/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/auth_widgets.dart'; // NeonStrokeContainer, NeonButton, GradientText, NeonColors

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    final sh = MediaQuery.of(context).size.height;

    // Figma base design
    const baseW = 402;
    const baseH = 874;

    double dx(double v) => sw * (v / baseW);
    double dy(double v) => sh * (v / baseH);

    return Scaffold(
      backgroundColor: const Color(0xFF0E101C),
      body: Stack(
        children: [

          /// ============================
          ///      VIDEO TOP BOX
          /// ============================
          Positioned(
            left: dx(29),
            top: dy(41),
            child: NeonStrokeContainer(
              width: dx(345),
              height: dy(460),
              radius: dx(40),
              strokeWidth: dx(2),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(dx(40)),
                child: const Center(
                  child: Text(
                    "Video preview (6–10s)",
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ),
            ),
          ),

          /// ============================
          ///      WELCOME TEXTS
          /// ============================
          Positioned(
            left: dx(9),
            top: dy(526),
            width: dx(384),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                /// "Welcome to AI Max"
                GradientText(
                  text: "Welcome to AI Max",
                  style: TextStyle(
                    fontFamily: "Alexandria",
                    fontWeight: FontWeight.w600, // SemiBold
                    fontSize: 16, // 16
                  ),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFFFFFFF),
                      Color(0xFF0448C7),
                      Color(0xFF795AE0),
                    ],
                    stops: [0.0, 0.71, 1.0],
                  ),
                ),

                SizedBox(height: dy(12)),

                /// "The most powerful AI generator..."
                GradientText(
                  text: "The most powerful AI generator,\nmore affordable than any other",
                  style: TextStyle(
                    fontFamily: "Alexandria",
                    fontWeight: FontWeight.w600, // SemiBold
                    fontSize: 16, // 16
                    height: 1.1,
                  ),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFFFFFFF),
                      Color(0xFF0448C7),
                      Color(0xFF795AE0),
                    ],
                    stops: [0.0, 0.71, 1.0],
                  ),
                ),
              ],
            ),
          ),

          /// ============================
          ///    CONTINUE WITH GOOGLE
          /// ============================
          Positioned(
            left: dx(26),
            top: dy(736),
            width: dx(350),
            height: dy(75),
            child: NeonButton(
              radius: dx(50),
              text: "Continue with Google",
              iconAsset: "assets/icons/google.png",
              iconSize: 25,
              textsize: 16, // 16
              fontFamily: "Alexandria", // Alexandria
              fontWeight: FontWeight.w600, // SemiBold
              onTap: () => Get.find<AuthController>().loginWithGoogle(),
            ),
          ),

          /// ============================
          ///    CONTINUE WITH APPLE ID
          /// ============================
          Positioned(
            left: dx(26),
            top: dy(821),
            width: dx(350),
            height: dy(75),
            child: NeonButton(
              radius: dx(50),
              text: "Continue with Apple ID",
              iconAsset: "assets/icons/apple.png",
              iconSize: 25,
              textsize: 16, // 16
              fontFamily: "Alexandria", // Alexandria
              fontWeight: FontWeight.w600, // SemiBold
              onTap: () => Get.find<AuthController>().loginWithApple(),
            ),
          ),
        ],
      ),
    );
  }
}