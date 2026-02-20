import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class TextToImageScreen extends StatefulWidget {
  const TextToImageScreen({super.key});

  @override
  State<TextToImageScreen> createState() => _TextToImageScreenState();
}

class _TextToImageScreenState extends State<TextToImageScreen> {
  /// ================= BASE =================
  final double baseW = 402;
  final double baseH = 874;

  final TextEditingController promptCtrl = TextEditingController();
  int promptCount = 0;

  int selectedFormat = 0;
  int selectedResolution = 0;
  int selectedGenerator = 0; // 0=Gen4, 1=Turbo, 2=Gemini2.5
  int selectedImageCount = 0; // 0 = 1-img, 1 = 4-img

  File? selectedImage; // 🔧 optional image for Gen4 Image

  /// ================= COLORS =================
  final Color bg = const Color(0xFF0E101C);
  final Color card = const Color(0xFF3B3B3B);
  final Color inactiveText = const Color(0xFF94978F);

  /// ================= GRADIENT =================
  LinearGradient get gradient => const LinearGradient(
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

  /// ================= DATA =================
  final List<String> gen4Formats = ['1:1', '3:4', '4:3', '9:16', '16:9', '21:9'];
  final List<String> geminiFormats = [
    '1:1',
    '2:3',
    '3:2',
    '3:4',
    '4:3',
    '4:5',
    '5:4',
    '9:16',
    '16:9',
    '21:9'
  ];

  final List<String> resolutions = ['720p', '1080p'];

  int get generatePrice {
    // 🔧 Gen4 Image
    if (selectedGenerator == 0) {
      if (selectedResolution == 0) {
        return selectedImageCount == 0 ? 5 : 20;
      } else {
        return selectedImageCount == 0 ? 8 : 32;
      }
    }
    // 🔧 Turbo model
    if (selectedGenerator == 1) {
      return selectedImageCount == 0 ? 2 : 8;
    }
    // 🔧 Gemini2.5
    return 5;
  }

  /// ================= UI HELPERS =================
  Widget gradientBorder({
    required Widget child,
    double radius = 10,
    double stroke = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
      ),
      padding: EdgeInsets.all(stroke),
      child: Container(
        decoration: BoxDecoration(
          color: card,
          borderRadius: BorderRadius.circular(radius - 1),
        ),
        child: child,
      ),
    );
  }

  Widget optionButton({
    required String text,
    required bool active,
    required VoidCallback onTap,
    required double sw,
    required double sh,
    double width = 55,
    double height = 26,
  }) {
    double sxWidth = width * sw / baseW;
    double syHeight = height * sh / baseH;

    return GestureDetector(
      onTap: onTap,
      child: gradientBorder(
        child: SizedBox(
          width: sxWidth,
          height: syHeight,
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontFamily: 'Alexandria',
                fontSize: syHeight * 0.4,
                fontWeight: FontWeight.w600,
                color: active ? Colors.white : inactiveText,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String t, double sw, double sh) {
    return Padding(
      padding: EdgeInsets.only(left: sx(15, sw)),
      child: Text(
        t,
        style: TextStyle(fontSize: sy(15, sh), color: Colors.white),
      ),
    );
  }

  /// ================= MODEL BUTTON =================
  Widget modelButton(double width, double height) {
    return PopupMenuButton<int>(
      color: bg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      onSelected: (v) {
        setState(() {
          selectedGenerator = v;
          selectedFormat = 0;
          selectedResolution = 0;
          selectedImageCount = 0;
          selectedImage = null; // 🔧 clear optional image
        });
      },
      itemBuilder: (_) => const [
        PopupMenuItem(value: 0, child: Text('Gen-4 Image', style: TextStyle(color: Colors.white))),
        PopupMenuItem(value: 1, child: Text('Turbo', style: TextStyle(color: Colors.white))),
        PopupMenuItem(value: 2, child: Text('Gemini-2.5', style: TextStyle(color: Colors.white))),
      ],
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(50),
        ),
        padding: const EdgeInsets.all(1),
        child: Container(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(49),
          ),
          alignment: Alignment.center,
          child: Text(
            ['Gen-4 Image', 'Turbo', 'Gemini-2.5'][selectedGenerator],
            style: const TextStyle(fontSize: 15, color: Colors.white),
          ),
        ),
      ),
    );
  }

  // =================== SCALING HELPERS ===================
  double sx(double w, double sw) => w * sw / baseW;
  double sy(double h, double sh) => h * sh / baseH;

  /// ================= IMAGE PICKER =================
  Future<void> pickImage() async {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  /// ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    final sh = MediaQuery.of(context).size.height;

    final formats = selectedGenerator == 2 ? geminiFormats : gen4Formats;

    return Scaffold(
      backgroundColor: bg,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: sy(160, sh)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: sy(15, sh)),

            /// ================= OPTIONAL IMAGE UPLOAD =================
            if (selectedGenerator == 0) ...[
              Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: sx(380, sw)),
                  child: GestureDetector(
                    onTap: pickImage,
                    child: gradientBorder(
                      radius: sx(15, sw),
                      child: Container(
                        width: double.infinity,
                        constraints: BoxConstraints(minHeight: sy(260, sh)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            selectedImage == null
                                ? Column(
                                    children: [
                                      Text(
                                        'Upload image here (optional)',
                                        style: TextStyle(color: inactiveText, fontSize: sy(12, sh)),
                                      ),
                                      SizedBox(height: sy(6, sh)),
                                      Image.asset(
                                        'assets/icons/image_click.png',
                                        width: sx(40, sw),
                                        height: sx(40, sw),
                                      ),
                                    ],
                                  )
                                : Image.file(
                                    selectedImage!,
                                    width: double.infinity,
                                    height: sy(260, sh),
                                    fit: BoxFit.cover,
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: sy(15, sh)),
            ],

            /// ================= PROMPT =================
            sectionTitle('Prompt', sw, sh),
            SizedBox(height: sy(10, sh)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: sx(11, sw)),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                width: sx(380, sw),
                constraints: BoxConstraints(
                  minHeight: sy(180, sh),
                  maxHeight: sy(400, sh),
                ),
                child: gradientBorder(
                  radius: 15,
                  child: Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(sx(12, sw)),
                        child: TextField(
                          controller: promptCtrl,
                          maxLength: 1000,
                          maxLines: null,
                          onChanged: (v) => setState(() => promptCount = v.length),
                          style: TextStyle(color: Colors.white, fontSize: sy(15, sh)),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            counterText: '',
                            isCollapsed: true,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: sy(6, sh),
                        right: sx(12, sw),
                        child: Text(
                          '$promptCount/1000',
                          style: TextStyle(fontSize: sy(10, sh), color: inactiveText),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: sy(15, sh)),

            /// ================= FORMAT =================
            sectionTitle('Format', sw, sh),
            SizedBox(height: sy(7, sh)),
            Padding(
              padding: EdgeInsets.only(left: sx(15, sw)),
              child: Wrap(
                spacing: sx(7, sw),
                runSpacing: sy(10, sh),
                children: List.generate(formats.length, (i) {
                  return optionButton(
                    text: formats[i],
                    active: selectedFormat == i,
                    onTap: () => setState(() => selectedFormat = i),
                    sw: sw,
                    sh: sh,
                  );
                }),
              ),
            ),

            SizedBox(height: sy(15, sh)),

            /// ================= RESOLUTION + IMAGE COUNT =================
            sectionTitle('Resolution', sw, sh),
            SizedBox(height: sy(7, sh)),
            Padding(
              padding: EdgeInsets.only(left: sx(15, sw)),
              child: Wrap(
                spacing: sx(7, sw),
                runSpacing: sy(7, sh),
                children: [
                  ...List.generate(resolutions.length, (i) {
                    return optionButton(
                      text: resolutions[i],
                      active: selectedResolution == i,
                      onTap: () => setState(() => selectedResolution = i),
                      sw: sw,
                      sh: sh,
                    );
                  }),
                  if (selectedGenerator != 2) ...[
                    optionButton(
                      text: '1-img',
                      width: 65,
                      active: selectedImageCount == 0,
                      onTap: () => setState(() => selectedImageCount = 0),
                      sw: sw,
                      sh: sh,
                    ),
                    optionButton(
                      text: '4-img',
                      width: 65,
                      active: selectedImageCount == 1,
                      onTap: () => setState(() => selectedImageCount = 1),
                      sw: sw,
                      sh: sh,
                    ),
                  ],
                ],
              ),
            ),

            SizedBox(height: sy(20, sh)),

            /// ================= MODEL + GENERATE =================
            Padding(
              padding: EdgeInsets.symmetric(horizontal: sx(11, sw)),
              child: Row(
                children: [
                  // Model button
                  Container(
                    width: sx(130, sw),
                    height: sy(50, sh),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.blue,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0038FF).withOpacity(0.35),
                          offset: Offset(-3 * sw / baseW, 3 * sh / baseH),
                          blurRadius: 5,
                        ),
                        BoxShadow(
                          color: const Color(0xFFF8003B).withOpacity(0.35),
                          offset: Offset(3 * sw / baseW, -3 * sh / baseH),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: modelButton(sx(130, sw), sy(50, sh)),
                  ),

                  SizedBox(width: sx(6, sw)),

                  // Generate button
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (promptCtrl.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please enter a prompt before generating.'),
                              backgroundColor: Colors.redAccent,
                            ),
                          );
                          return;
                        }

                        // ✅ Backend chaqirish joyi
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Generate tapped! Backend not connected yet.'),
                          ),
                        );
                      },
                      child: Container(
                        height: sy(50, sh),
                        decoration: BoxDecoration(
                          gradient: gradient,
                          borderRadius: BorderRadius.circular(50),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF0038FF).withOpacity(0.35),
                              offset: Offset(-3 * sw / baseW, 3 * sh / baseH),
                              blurRadius: 5,
                            ),
                            BoxShadow(
                              color: const Color(0xFFF8003B).withOpacity(0.35),
                              offset: Offset(3 * sw / baseW, -3 * sh / baseH),
                              blurRadius: 5,
                            ),
                          ],
                        ),
                        padding: EdgeInsets.all(sx(1, sw)),
                        child: Container(
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(49),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Generate for $generatePrice',
                                style: TextStyle(fontSize: sy(15, sh), color: Colors.white),
                              ),
                              SizedBox(width: sx(6, sw)),
                              Image.asset(
                                'assets/icons/mix_star.png',
                                width: sx(20, sw),
                                height: sy(20, sh),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}