import 'package:flutter/material.dart';
import '../../core/widgets/bottom_nav_bar.dart';

// ================= IMPORT SCREENS =================
import 'package:ai_max/modules/generation/image_to_video.dart';
import 'package:ai_max/modules/generation/text_to_video.dart';
import 'package:ai_max/modules/generation/text_to_image.dart';
import 'package:ai_max/modules/generation/video_to_video.dart';
import 'package:ai_max/modules/generation/sounds.dart';

class GenerationScreen extends StatefulWidget {
  final int initialTab; // <-- YANGI

  const GenerationScreen({super.key, this.initialTab = 1}); // default Image to Video

  @override
  State<GenerationScreen> createState() => _GenerationScreenState();
}

class _GenerationScreenState extends State<GenerationScreen> {
  final double baseW = 402;
  final double baseH = 874;

  static const Color bg = Color(0xFF0E101C);

  static const LinearGradient gradient = LinearGradient(
    colors: [
      Color(0xFFFF2CF7),
      Color(0xFFFB047B),
      Color(0xFFFF7EBC),
      Color(0x66FFFFFF),
      Color(0xFF49FFE9),
      Color(0xFF130EFF),
    ],
    stops: [0, 0.2, 0.37, 0.58, 0.73, 1],
  );

  // --- Bottom nav bar va tab uchun ValueNotifier
  final ValueNotifier<int> bottomIndex = ValueNotifier<int>(3); // Generation tab default
  final ValueNotifier<int> activeTab = ValueNotifier<int>(1);   // Image to Video default

  @override
  void initState() {
    super.initState();
    activeTab.value = widget.initialTab; // <-- Kerakli tabni ochish
  }

  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    final sh = MediaQuery.of(context).size.height;

    double sx(double w) => w * sw / baseW;
    double sy(double h) => h * sh / baseH;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Stack(
          children: [
            /// ================= MAIN COLUMN =================
            Column(
              children: [
                SizedBox(height: sy(15)),

                /// ================= HEADER + TAB SELECTOR =================
                ValueListenableBuilder<int>(
                  valueListenable: activeTab,
                  builder: (context, value, _) {
                    return PopupMenuButton<int>(
                      color: bg,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      onSelected: (v) => activeTab.value = v,
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 0,
                          child: Text('Text to Image',
                              style: TextStyle(color: Colors.white)),
                        ),
                        PopupMenuItem(
                          value: 1,
                          child: Text('Image to Video',
                              style: TextStyle(color: Colors.white)),
                        ),
                        PopupMenuItem(
                          value: 2,
                          child: Text('Video to Video',
                              style: TextStyle(color: Colors.white)),
                        ),
                        PopupMenuItem(
                          value: 3,
                          child: Text('Text to Video',
                              style: TextStyle(color: Colors.white)),
                        ),
                        PopupMenuItem(
                          value: 4,
                          child: Text('Sounds',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ],
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _getTabName(value),
                            style: const TextStyle(
                              fontFamily: 'Alexandria',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: sx(3)),
                          Image.asset(
                            'assets/icons/change.png',
                            width: sx(24),
                            height: sy(24),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: sy(10)),

                /// ================= GLOBAL GRADIENT LINE =================
                Container(
                  width: sx(402),
                  height: sy(3),
                  decoration: BoxDecoration(
                    gradient: gradient,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                SizedBox(height: sy(0)),

                /// ================= ACTIVE CONTENT =================
                Expanded(
                  child: ValueListenableBuilder<int>(
                    valueListenable: activeTab,
                    builder: (context, value, _) {
                      return IndexedStack(
                        index: value,
                        children: const [
                          TextToImageScreen(),
                          ImageToVideoScreen(),
                          VideoToVideoScreen(),
                          TextToVideoScreen(),
                          SoundsScreen(),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),

            /// ================= BOTTOM NAV BAR =================
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: bottomNavBar(
                sw,
                sy,
                bottomIndex,
                (index) {
                  bottomIndex.value = index;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= TAB NAME =================
  String _getTabName(int index) {
    switch (index) {
      case 0:
        return 'Text to Image';
      case 1:
        return 'Image to Video';
      case 2:
        return 'Video to Video';
      case 3:
        return 'Text to Video';
      case 4:
        return 'Sounds';
      default:
        return '';
    }
  }
}