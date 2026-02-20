import 'package:ai_max/core/widgets/bottom_nav_bar.dart';
import 'package:ai_max/modules/home/user_star_balance.dart';
import 'package:ai_max/modules/notification/notification_screen.dart';
import 'package:ai_max/modules/star/star_screen.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

// ===================== CONTROLLER =====================
class HomeController {
  final ValueNotifier<int> currentIndex = ValueNotifier<int>(0);
  final ValueNotifier<int> selectedButton = ValueNotifier<int>(-1);

  final List<String> actionLabels = [
    "Image to Video",
    "Text to Video",
    "Edit Video",
    "Text to Image",
    "Face Sync",
    "Animation",
    "Sounds AI",
    "Style Image",
  ];

  final List<String> actionIcons = [
    "assets/icons/image_to_video.png",
    "assets/icons/text_to_video.png",
    "assets/icons/edit_video.png",
    "assets/icons/text_to_image.png",
    "assets/icons/face_sync.png",
    "assets/icons/animation.png",
    "assets/icons/sounds_ai.png",
    "assets/icons/style_image.png",
  ];

  void changeNavIndex(int index) => currentIndex.value = index;
  void selectActionButton(int index) => selectedButton.value = index;
}

// ===================== HOMESCREEN =====================
class HomeScreen extends StatefulWidget {
  final void Function(int index, int initialTab)? onOpenGenerationTab;

  const HomeScreen({super.key, this.onOpenGenerationTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = HomeController();
  final List<VideoPlayerController> videoControllers = [];

  // demo uchun user star qiymatlari
  int userWhiteStars = 0;
  int userYellowStars = 0;

  @override
  void initState() {
    super.initState();
    for (int i = 1; i <= 10; i++) {
      final vc = VideoPlayerController.asset('assets/videos/video_$i.mp4')
        ..initialize().then((_) => setState(() {}))
        ..setLooping(true)
        ..play();
      videoControllers.add(vc);
    }

    // API orqali user starlarini olish mumkin
    // getUserStars();
  }

  @override
  void dispose() {
    for (var vc in videoControllers) {
      vc.dispose();
    }
    super.dispose();
  }

  void _onActionTap(int index) {
    controller.selectActionButton(index);

    int initialTab = 1; // default Image to Video
    switch (index) {
      case 0:
        initialTab = 1;
        break;
      case 1:
        initialTab = 3;
        break;
      case 2:
        initialTab = 2;
        break;
      case 3:
        initialTab = 0;
        break;
      case 4:
        initialTab = 4;
        break;
      case 5:
        initialTab = 2;
        break;
      case 6:
        initialTab = 4;
        break;
      case 7:
        initialTab = 0;
        break;
    }

    widget.onOpenGenerationTab?.call(3, initialTab);
  }

  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    final sh = MediaQuery.of(context).size.height;

    const baseW = 402.0;
    const baseH = 874.0;

    double sx(double w) => w * sw / baseW;
    double sy(double h) => h * sh / baseH;

    final trendingTextGradient = const LinearGradient(
      colors: [
        Color(0xFFFF45F3),
        Color(0xFFFFFFFF),
        Color(0xFFFFFFFF),
        Color(0xFF81E4E4),
      ],
      stops: [0, 0.39, 0.58, 1.0],
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0E101C),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: sy(3)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: sy(5)),

              // ===================== TOP IMAGE + STAR GROUP =====================
              Padding(
                padding: EdgeInsets.symmetric(horizontal: sx(6)),
                child: Container(
                  width: double.infinity,
                  height: sy(215),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(10),
                    image: const DecorationImage(
                      image: AssetImage("assets/images/top_image.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Notification
                      Positioned(
                        left: sx(14),
                        top: sy(16),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => NotificationScreen()),
                            );
                          },
                          child: Image.asset(
                            "assets/icons/notification.png",
                            width: sx(20),
                            height: sy(20),
                          ),
                        ),
                      ),

/// ===== STAR BALANCE (top-right) =====
          Positioned(
            right: sx (11),
            top: sy (15),
            child: GestureDetector(
              onTap: () {
                // Bosganda StarScreen-ga o'tish
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StarScreen()),
                );
              },
               child: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      // ===== USER BALANCE =====
      ValueListenableBuilder<int>(
        valueListenable: UserStarBalance().starNotifier,
        builder: (context, value, _) {
          return Text(
            value.toString(),
            style: TextStyle(
              fontFamily: 'Alexandria',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          );
        },
      ),

      SizedBox(width: sx(3)), // masofa

      // ===== STAR ICON =====
      Image.asset(
        "assets/icons/rate.png",
        width: sx(20),
        height: sy(20),
      ),
    ],
  ),
            ),
          ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: sy(15)),

              // ===================== ACTION BUTTONS =====================
              Padding(
                padding: EdgeInsets.symmetric(horizontal: sx(8)),
                child: ValueListenableBuilder<int>(
                  valueListenable: controller.selectedButton,
                  builder: (_, selectedIndex, __) {
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        mainAxisExtent: sy(55),
                        crossAxisSpacing: sx(8),
                        mainAxisSpacing: sy(8),
                      ),
                      itemCount: controller.actionLabels.length,
                      itemBuilder: (context, i) {
                        return GestureDetector(
                          onTap: () => _onActionTap(i),
                          child: CustomPaint(
                            painter: GradientBorderPainter(
                              radius: 15,
                              strokeWidth: 1,
                              isActive: true,
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF0E101C),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    controller.actionIcons[i],
                                    width: sx(25),
                                    height: sy(25),
                                  ),
                                  SizedBox(height: sy(4)),
                                  Text(
                                    controller.actionLabels[i],
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Alexandria',
                                      fontSize: 10,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              SizedBox(height: sy(11)),

              // ===================== TRENDING TEXT =====================
              Padding(
                padding: EdgeInsets.symmetric(horizontal: sx(8)),
                child: ShaderMask(
                  shaderCallback: (bounds) => trendingTextGradient.createShader(
                      Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
                  child: const Text(
                    "The best trending videos generated by Runway-ML",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Alexandria',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              SizedBox(height: sy(11)),

              // ===================== VIDEO SHORTS GRID =====================
              Padding(
                padding: EdgeInsets.symmetric(horizontal: sx(8)),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: sx(10),
                    mainAxisSpacing: sy(10),
                    childAspectRatio: 184 / 138,
                  ),
                  itemCount: videoControllers.length,
                  itemBuilder: (_, index) {
                    final vc = videoControllers[index];
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          vc.value.isInitialized
                              ? AspectRatio(
                                  aspectRatio: vc.value.aspectRatio,
                                  child: VideoPlayer(vc),
                                )
                              : Container(
                                  color: Colors.grey[800],
                                ),
                          Icon(
                            Icons.play_circle_fill,
                            color: Colors.white70,
                            size: sx(40),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: sy(20)),
            ],
          ),
        ),
      ),

      // ===================== Bottom Navigation Bar =====================
      bottomNavigationBar: bottomNavBar(
        sw,
        sy,
        controller.currentIndex,
        (index) {
          controller.currentIndex.value = index;
        },
      ),
    );
  }
}

// ===================== GRADIENT BORDER PAINTER =====================
class GradientBorderPainter extends CustomPainter {
  final double radius;
  final double strokeWidth;
  final bool isActive;

  const GradientBorderPainter({
    required this.radius,
    required this.strokeWidth,
    this.isActive = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));

    final paint = Paint()
      ..shader = LinearGradient(
        colors: isActive
            ? const [
                Color(0xFFFF2CF7),
                Color(0xFFFB047B),
                Color(0xFFFF7EBC),
                Color(0xFFFFFFFF),
                Color(0xFF49FFE9),
                Color(0xFF130EFF),
              ]
            : [Colors.grey, Colors.grey],
        stops: isActive ? const [0, 0.2, 0.37, 0.58, 0.73, 1.0] : null,
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant GradientBorderPainter oldDelegate) => true;
}