import 'package:flutter/material.dart';

class TextToVideoScreen extends StatefulWidget {
  const TextToVideoScreen({super.key});

  @override
  State<TextToVideoScreen> createState() => _TextToVideoScreenState();
}

class _TextToVideoScreenState extends State<TextToVideoScreen> {
  /// ================= BASE =================
  final double baseW = 402;
  final double baseH = 874;

  final TextEditingController promptCtrl = TextEditingController();
  int promptCount = 0;

  int selectedFormat = 0;
  int selectedDuration = 0;
  int selectedGenerator = 0; // 0=Gen4.5, 1=Veo3.1, 2=Veo3.1 Fast
  bool audioActive = true;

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
  final List<String> gen4Formats = ['16:9'];
  final List<String> veoFormats = ['16:9', '9:16'];

  final List<String> gen4Durations = ['5 sec', '8 sec', '10 sec'];
  final List<String> veoDurations = ['4 sec', '6 sec', '8 sec'];

  /// ================= PRICE LOGIC =================
  int get generatePrice {
    if (promptCtrl.text.isEmpty) return 0; // prompt required
    if (selectedGenerator == 0) {
      // Gen-4.5
      switch (selectedDuration) {
        case 0:
          return 250;
        case 1:
          return 400;
        case 2:
          return 500;
        default:
          return 250;
      }
    } else if (selectedGenerator == 1) {
      // Veo-3.1
      switch (selectedDuration) {
        case 0:
          return audioActive ? 160 : 80;
        case 1:
          return audioActive ? 240 : 120;
        case 2:
          return audioActive ? 320 : 160;
        default:
          return 160;
      }
    } else {
      // Veo-3.1 Fast
      switch (selectedDuration) {
        case 0:
          return audioActive ? 60 : 40;
        case 1:
          return audioActive ? 90 : 60;
        case 2:
          return audioActive ? 120 : 80;
        default:
          return 80;
      }
    }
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
    final w = width * sw / baseW;
    final h = height * sh / baseH;

    return GestureDetector(
      onTap: onTap,
      child: gradientBorder(
        child: SizedBox(
          width: w,
          height: h,
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: h * 0.4,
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
          selectedDuration = 0;
          audioActive = true; // reset
        });
      },
      itemBuilder: (_) => const [
        PopupMenuItem(value: 0, child: Text('Gen-4.5', style: TextStyle(color: Colors.white))),
        PopupMenuItem(value: 1, child: Text('Veo-3.1', style: TextStyle(color: Colors.white))),
        PopupMenuItem(value: 2, child: Text('Veo-3.1 Fast', style: TextStyle(color: Colors.white))),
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
            ['Gen-4.5', 'Veo-3.1', 'Veo-3.1 Fast'][selectedGenerator],
            style: const TextStyle(fontSize: 15, color: Colors.white),
          ),
        ),
      ),
    );
  }

  /// ================= SCALING =================
  double sx(double w, double sw) => w * sw / baseW;
  double sy(double h, double sh) => h * sh / baseH;

  /// ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    final sh = MediaQuery.of(context).size.height;

    final formats = selectedGenerator == 0 ? gen4Formats : veoFormats;
    final durations = selectedGenerator == 0 ? gen4Durations : veoDurations;

    return Scaffold(
      backgroundColor: bg,
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: sy(160, sh)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: sy(15, sh)),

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
                children: [
                  ...List.generate(formats.length, (i) {
                    // Gen-4.5 -> informational only
                    final active = selectedGenerator == 0 ? true : selectedFormat == i;
                    return optionButton(
                      text: formats[i],
                      active: active,
                      onTap: selectedGenerator == 0 ? () {} : () => setState(() => selectedFormat = i),
                      sw: sw,
                      sh: sh,
                    );
                  }),

                  /// 🔊 AUDIO BUTTON (faqat Veo modellarida)
                  if (selectedGenerator != 0)
                    optionButton(
                      text: 'Audio',
                      width: 70,
                      height: 26,
                      active: audioActive,
                      onTap: () => setState(() => audioActive = !audioActive),
                      sw: sw,
                      sh: sh,
                    ),

                  /// 🔹 Gen-4.5 informational buttons 720p + 24fps
                  if (selectedGenerator == 0) ...[
                    optionButton(
                      text: '720p',
                      active: true,
                      onTap: () {},
                      sw: sw,
                      sh: sh,
                    ),
                    optionButton(
                      text: '24fps',
                      active: true,
                      onTap: () {},
                      sw: sw,
                      sh: sh,
                    ),
                  ],
                ],
              ),
            ),

            SizedBox(height: sy(15, sh)),

            /// ================= DURATION =================
            sectionTitle('Duration', sw, sh),
            SizedBox(height: sy(7, sh)),
            Padding(
              padding: EdgeInsets.only(left: sx(15, sw)),
              child: Wrap(
                spacing: sx(7, sw),
                runSpacing: sy(7, sh),
                children: List.generate(durations.length, (i) {
                  return optionButton(
                    text: durations[i],
                    active: selectedDuration == i,
                    onTap: () => setState(() => selectedDuration = i),
                    sw: sw,
                    sh: sh,
                  );
                }),
              ),
            ),

            SizedBox(height: sy(20, sh)),

            /// ================= MODEL + GENERATE =================
            Padding(
              padding: EdgeInsets.symmetric(horizontal: sx(11, sw)),
              child: Row(
                children: [
                  Container(
                    width: sx(130, sw),
                    height: sy(50, sh),
                    decoration: BoxDecoration(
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
                    child: modelButton(sx(130, sw), sy(50, sh)),
                  ),
                  SizedBox(width: sx(6, sw)),
                  Expanded(
  child: GestureDetector(
    onTap: () {
      if (promptCtrl.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter a prompt')),
        );
        return; // Majburiy prompt bo‘lmasa generate ishlamaydi
      }

      // Shu yerda generate logikasi ishlaydi
      print('Generating video...');
    },
    child: Container(
      height: sy(50, sh),
      decoration: BoxDecoration(
        gradient: gradient, // Gradient har doim ko'rinadi → active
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
            ),
          ],
        ),
      ),
    );
  }
}