import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ImageToVideoScreen extends StatefulWidget {
  const ImageToVideoScreen({super.key});

  @override
  State<ImageToVideoScreen> createState() => _ImageToVideoScreenState();
}

class _ImageToVideoScreenState extends State<ImageToVideoScreen> {
  /// ================= BASE SIZE =================
  final double baseW = 402;
  final double baseH = 874;

  /// ================= CONTROLLERS =================
  final TextEditingController promptCtrl = TextEditingController();
  int promptCount = 0;

  /// ================= STATE =================
  int selectedFormat = 0;
  int selectedDuration = 0;
  int selectedGenerator = 0;
  bool audioActive = true;

  /// ================= IMAGE =================
  File? selectedImage;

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
  final List<String> gen4Formats = ['16:9', '9:16', '4:3', '3:4', '1:1', '21:9'];
  final List<String> veoFormats = ['16:9', '9:16'];

  final List<String> gen4Durations = ['5 sec', '10 sec'];
  final List<String> veoDurations = ['4 sec', '6 sec', '8 sec'];

  /// ================= GENERATE PRICE =================
  int get generatePrice {
    if (selectedGenerator == 0) {
      return selectedDuration == 0 ? 25 : 50;
    }
    if (selectedGenerator == 2) {
      return audioActive
          ? [60, 90, 120][selectedDuration]
          : [40, 60, 80][selectedDuration];
    }
    return audioActive
        ? [160, 240, 320][selectedDuration]
        : [80, 120, 160][selectedDuration];
  }

  /// ================= UI HELPERS =================
  double sw = 402;
  double sh = 874;

  double sx(double w) => w * sw / baseW;
  double sy(double h) => h * sh / baseH;

  Widget gradientBorder({required Widget child, double radius = 10, double stroke = 1}) {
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
    double width = 55,
    double height = 26,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: gradientBorder(
        child: SizedBox(
          width: sx(width),
          height: sy(height),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontFamily: 'Alexandria',
                fontSize: sy(height * 0.4),
                fontWeight: FontWeight.w600,
                color: active ? Colors.white : inactiveText,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String t, {double fontSize = 15}) {
    return Padding(
      padding: EdgeInsets.only(left: sx(15)),
      child: Text(
        t,
        style: TextStyle(fontSize: sy(fontSize), color: Colors.white),
      ),
    );
  }

  Widget modelButton(double width, double height) {
    return PopupMenuButton<int>(
      color: bg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(sx(20))),
      onSelected: (v) {
        setState(() {
          selectedGenerator = v;
          selectedFormat = 0;
          selectedDuration = 0;
        });
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: 0, child: Text('Gen4 Turbo', style: TextStyle(color: Colors.white, fontSize: sy(14)))),
        PopupMenuItem(value: 1, child: Text('Veo3.1', style: TextStyle(color: Colors.white, fontSize: sy(14)))),
        PopupMenuItem(value: 2, child: Text('Veo3.1 Fast', style: TextStyle(color: Colors.white, fontSize: sy(14)))),
      ],
      child: Container(
        width: sx(width),
        height: sy(height),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(sy(height / 2)),
        ),
        padding: EdgeInsets.all(sx(1)),
        child: Container(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(sy(height / 2 - 1)),
          ),
          alignment: Alignment.center,
          child: Text(
            ['Gen4 Turbo', 'Veo3.1', 'Veo3.1 Fast'][selectedGenerator],
            style: TextStyle(fontSize: sy(15), color: Colors.white),
          ),
        ),
      ),
    );
  }

  /// ================= IMAGE PICKER =================
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        selectedImage = File(pickedFile.path);
      });
    }
  }

  /// ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    sw = size.width;
    sh = size.height;

    final bool isGen4 = selectedGenerator == 0;
    final formats = isGen4 ? gen4Formats : veoFormats;
    final durations = isGen4 ? gen4Durations : veoDurations;

    return Scaffold(
      backgroundColor: bg,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: sy(160)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: sy(15)),

            /// ================= UPLOAD IMAGE =================
            Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: sx(380)),
                child: GestureDetector(
                  onTap: pickImage,
                  child: gradientBorder(
                    radius: sx(15),
                    child: Container(
                      width: double.infinity,
                      constraints: BoxConstraints(minHeight: sy(260)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          selectedImage == null
                              ? Column(
                                  children: [
                                    Text(
                                      'Upload image here (required)',
                                      style: TextStyle(color: inactiveText, fontSize: sy(12)),
                                    ),
                                    SizedBox(height: sy(6)),
                                    Image.asset(
                                      'assets/icons/image_click.png',
                                      width: sx(40),
                                      height: sx(40),
                                    ),
                                  ],
                                )
                              : Image.file(
                                  selectedImage!,
                                  width: double.infinity,
                                  height: sy(260),
                                  fit: BoxFit.cover,
                                ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: sy(15)),

            /// ================= PROMPT =================
            sectionTitle('Prompt'),
            SizedBox(height: sy(10)),
            Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: sx(380)),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: sy(100),
                    maxHeight: sy(400),
                  ),
                  child: gradientBorder(
                    radius: sx(15),
                    child: Stack(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(sx(12)),
                          child: TextField(
                            controller: promptCtrl,
                            maxLength: 1000,
                            maxLines: null,
                            onChanged: (v) => setState(() => promptCount = v.length),
                            style: TextStyle(color: Colors.white, fontSize: sy(15)),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              counterText: '',
                              isCollapsed: true,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: sy(6),
                          right: sx(12),
                          child: Text(
                            '$promptCount/1000',
                            style: TextStyle(color: inactiveText, fontSize: sy(10)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: sy(15)),

            /// ================= FORMAT =================
            sectionTitle('Format'),
            SizedBox(height: sy(7)),
            Padding(
              padding: EdgeInsets.only(left: sx(15)),
              child: Wrap(
                spacing: sx(7),
                runSpacing: sy(7),
                children: [
                  ...List.generate(formats.length, (i) {
                    return optionButton(
                      text: formats[i],
                      active: selectedFormat == i,
                      onTap: () => setState(() => selectedFormat = i),
                    );
                  }),
                  if (selectedGenerator != 0)
                    optionButton(
                      text: audioActive ? 'Audio ON' : 'Audio OFF',
                      width: 80,
                      height: 25,
                      active: audioActive,
                      onTap: () => setState(() => audioActive = !audioActive),
                    ),
                ],
              ),
            ),

            SizedBox(height: sy(15)),

            /// ================= DURATION =================
            sectionTitle('Duration'),
            SizedBox(height: sy(7)),
            Padding(
              padding: EdgeInsets.only(left: sx(15)),
              child: Wrap(
                spacing: sx(7),
                runSpacing: sy(7),
                children: List.generate(durations.length, (i) {
                  return optionButton(
                    text: durations[i],
                    active: selectedDuration == i,
                    onTap: () => setState(() => selectedDuration = i),
                  );
                }),
              ),
            ),

            SizedBox(height: sy(20)),

            /// ================= MODEL + GENERATE =================
            Padding(
  padding: EdgeInsets.symmetric(horizontal: sx(11)),
  child: Row(
    children: [
      /// ================= MODEL BUTTON =================
      Container(
        width: sx(130),
        height: sy(50),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(sy(50)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0038FF).withOpacity(0.35),
              offset: Offset(-sx(3), sy(3)),
              blurRadius: 5,
            ),
            BoxShadow(
              color: const Color(0xFFF8003B).withOpacity(0.35),
              offset: Offset(sx(3), -sy(3)),
              blurRadius: 5,
            ),
          ],
        ),
        child: modelButton(130, 50),
      ),

      SizedBox(width: sx(6)),

      /// ================= GENERATE BUTTON =================
      Expanded(
        child: GestureDetector(
          onTap: () {
            // Agar rasm tanlanmagan bo'lsa
            if (selectedImage == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Please upload an image before generating.'),
                  backgroundColor: Colors.redAccent,
                ),
              );
              return;
            }

            // ✅ Shu yerga generate qilish funksiyangizni qo‘ying
            // generateVideo();
          },
          child: Container(
            height: sy(50),
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(sy(50)),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0038FF).withOpacity(0.35),
                  offset: Offset(-sx(3), sy(3)),
                  blurRadius: 5,
                ),
                BoxShadow(
                  color: const Color(0xFFF8003B).withOpacity(0.35),
                  offset: Offset(sx(3), -sy(3)),
                  blurRadius: 5,
                ),
              ],
            ),
            padding: EdgeInsets.all(sx(1)),
            child: Container(
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(sy(49)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Generate for $generatePrice',
                    style: TextStyle(fontSize: sy(15), color: Colors.white),
                  ),
                  SizedBox(width: sx(6)),
                  Image.asset(
                    'assets/icons/mix_star.png',
                    width: sx(20),
                    height: sy(20),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ],
  ),
),
          ],
        ),
      ),
    );
  }
}