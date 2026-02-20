import 'dart:math';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../../core/widgets/bottom_nav_bar.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final double baseWidth = 402;
  final double baseHeight = 874;
  final ValueNotifier<int> currentIndex = ValueNotifier<int>(1);
  final Random _rnd = Random();

  bool isGenerating = false;

  final Map<String, List<String>> videoPromptsByCategory = {
    "Dynamic Nature": [
      "Camera slowly moving through forest while leaves sway in the wind, natural light, realistic motion",
      "Water flowing rapidly down a mountain river, cinematic drone shot",
      "Time-lapse of clouds rolling over hills, dramatic sky",
      "Tall grass moving gently in sunset wind, calm atmosphere",
      "Ocean waves crashing against rocks, slow motion, detailed water physics",
      "Sunlight breaking through clouds over valley, cinematic wide shot",
    ],
  };

  final Map<String, List<String>> imagePromptsByCategory = {
    "Nature": [
      "Wide mountain landscape covered in snow, dramatic cloudy sky, ultra realistic photography",
      "Tropical jungle with sunlight rays through dense trees, misty air",
      "Desert scene with sand dunes at sunset, cinematic wide angle",
      "Peaceful lake surrounded by autumn forest, reflection on water",
      "Rocky coastline with powerful ocean waves, stormy weather",
      "Forest waterfall hidden between cliffs, high detail realism",
    ],
  };

  List<String> currentVideoPrompts = [];
  List<String> currentImagePrompts = [];

  @override
  void initState() {
    super.initState();
    refreshPrompts();
  }

  /// ALWAYS RETURN 6 ITEMS
  List<String> _pickRandomFromMap(
      Map<String, List<String>> source, int count) {
    final all = source.values.expand((e) => e).toList();

    if (all.length < count) {
      throw Exception("Prompts yetarli emas");
    }

    all.shuffle(_rnd);
    return all.take(count).toList();
  }

  void refreshPrompts() {
    setState(() {
      currentVideoPrompts =
          _pickRandomFromMap(videoPromptsByCategory, 6);
      currentImagePrompts =
          _pickRandomFromMap(imagePromptsByCategory, 6);
    });
  }

  Future<String> generateImage(String prompt) async {
    final response = await http.post(
      Uri.parse("https://your-backend.com/api/generate-image"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "prompt": prompt,
        "model": "gen4",
        "resolution": "1280x720",
        "ratio": "16:9",
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["imageUrl"];
    } else {
      throw Exception("Generation failed");
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sw = size.width;
    final sh = size.height;

    double sx(double w) => w * sw / baseWidth;
    double sy(double h) => h * sh / baseHeight;

    return Scaffold(
      backgroundColor: const Color(0xFF0E101C),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: sx(15)),
              child: Column(
                children: [
                  SizedBox(height: sy(15)),

                  /// REFRESH BUTTON (SCROLL ICHIDA)
                  GestureDetector(
                    onTap: refreshPrompts,
                    child: _gradientBorder(
                      width: sx(380),
                      height: sy(40),
                      radius: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "Explore more AI prompts",
                            style: TextStyle(
                              fontFamily: 'Alexandria',
                              fontSize: 13,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 6),
                          Image(
                            image:
                                AssetImage("assets/icons/refresh.png"),
                            width: 20,
                            height: 20,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: sy(20)),

                  /// ALWAYS 3 ROW = 6 CARD
                  for (int row = 0; row < 3; row++)
                    Padding(
                      padding: EdgeInsets.only(bottom: sy(10)),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          _groupCard(
                            sx,
                            sy,
                            currentVideoPrompts[row * 2],
                            currentImagePrompts[row * 2],
                          ),
                          _groupCard(
                            sx,
                            sy,
                            currentVideoPrompts[row * 2 + 1],
                            currentImagePrompts[row * 2 + 1],
                          ),
                        ],
                      ),
                    ),

                  SizedBox(height: sy(100)),
                ],
              ),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: bottomNavBar(
              sw,
              sy,
              currentIndex,
              (index) {
                currentIndex.value = index;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _groupCard(
    double Function(double) sx,
    double Function(double) sy,
    String videoPrompt,
    String imagePrompt,
  ) {
    return Column(
      children: [
        Container(
          width: sx(180),
          height: sy(100),
          decoration: BoxDecoration(
            color: const Color(0xFF2A2A2A),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(height: sy(10)),
        _promptCard(sx, sy, videoPrompt, "Copy Video Prompt"),
        SizedBox(height: sy(10)),
        _promptCard(sx, sy, imagePrompt, "Generate Image"),
      ],
    );
  }

  Widget _promptCard(
    double Function(double) sx,
    double Function(double) sy,
    String prompt,
    String buttonText,
  ) {
    return Container(
      width: sx(180),
      height: sy(160),
      decoration: BoxDecoration(
        color: const Color(0xFF3B3B3B),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: sx(8)),
              child: Center(
                child: Text(
                  prompt,
                  textAlign: TextAlign.center,
                  maxLines: 6,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Alexandria',
                    fontSize: 12,
                    height: 1.5,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          GestureDetector(
            onTap: () async {
              if (buttonText == "Copy Video Prompt") {
                await Clipboard.setData(
                    ClipboardData(text: prompt));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Prompt copied")),
                );
                return;
              }

              if (isGenerating) return;

              try {
                setState(() => isGenerating = true);

                final imageUrl =
                    await generateImage(prompt);

                debugPrint("Generated: $imageUrl");

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content:
                          Text("Image generated successfully")),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Generation failed")),
                );
              } finally {
                setState(() => isGenerating = false);
              }
            },
            child: _gradientBorder(
              width: sx(180),
              height: sy(30),
              radiusBottom: true,
              child: isGenerating
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      buttonText,
                      style: const TextStyle(
                        fontFamily: 'Alexandria',
                        fontSize: 13,
                        color: Colors.white,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _gradientBorder({
    required double width,
    required double height,
    required Widget child,
    double radius = 10,
    bool radiusBottom = false,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF2CF7),
            Color(0xFFFB047B),
            Color(0xFFFF7EBC),
            Color(0xFFFFFFFF),
            Color(0xFF49FFE9),
            Color(0xFF130EFF),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Container(
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: const Color(0xFF0E101C),
          borderRadius: BorderRadius.circular(radius - 1),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}