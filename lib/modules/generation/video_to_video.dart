import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

class VideoToVideoScreen extends StatefulWidget {
  const VideoToVideoScreen({super.key});

  @override
  State<VideoToVideoScreen> createState() => _VideoToVideoScreenState();
}

class _VideoToVideoScreenState extends State<VideoToVideoScreen> {
  /// ================= BASE SIZE =================
  final double baseW = 402;
  final double baseH = 874;

  /// ================= CONTROLLERS =================
  final TextEditingController promptCtrl = TextEditingController();
  int promptCount = 0;

  /// ================= STATE =================
  int selectedFormat = 0;
  int selectedDuration = 4; // default = 5 sec (index 4)
  int selectedModel = 0;

  File? videoFile;
  File? imageFile;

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
  final List<String> alephFormats = ['16:9']; // faqat bitta format
  final List<String> alephDurations = ['1 sec', '2 sec', '3 sec', '4 sec', '5 sec'];
  final List<String> models = ['Gen-4 Aleph'];

  int get generatePrice {
    // price = duration_in_sec * 30 star
    return (selectedDuration + 1) * 15;
  }

  /// ================= SCALE HELPERS =================
  double sw = 402;
  double sh = 874;

  double sx(double w) => w * sw / baseW;
  double sy(double h) => h * sh / baseH;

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

  Widget sectionTitle(String t) {
    return Padding(
      padding: EdgeInsets.only(left: sx(15)),
      child: Text(
        t,
        style: TextStyle(fontSize: sy(15), color: Colors.white),
      ),
    );
  }

  /// ================= MODEL BUTTON =================
  Widget modelButton(double width, double height) {
    return PopupMenuButton<int>(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(sy(20)),
      ),
      onSelected: (v) {
        setState(() {
          selectedModel = v;
          selectedFormat = 0;
          selectedDuration = 4;
        });
      },
      itemBuilder: (_) => [
        ...List.generate(
          models.length,
          (i) => PopupMenuItem(
            value: i,
            child: Text(
              models[i],
              style: TextStyle(color: Colors.white, fontSize: sy(14)),
            ),
          ),
        ),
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
            models[selectedModel],
            style: TextStyle(fontSize: sy(15), color: Colors.white),
          ),
        ),
      ),
    );
  }

  /// ================= PICK FILES =================
  Future<void> pickVideo() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.video,
    );
    if (result != null && result.files.single.path != null) {
      setState(() => videoFile = File(result.files.single.path!));
    }
  }

  Future<void> pickImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );
    if (result != null && result.files.single.path != null) {
      setState(() => imageFile = File(result.files.single.path!));
    }
  }

  /// ================= GENERATE BUTTON LOGIC =================
  void onGenerate() {
    if (promptCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a prompt')),
      );
      return;
    }
    if (videoFile == null && imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload at least one file')),
      );
      return;
    }
    // 🎬 GENERATION START
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Generating video for $generatePrice stars...')),
    );
  }

  /// ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    sw = size.width;
    sh = size.height;

    final formats = alephFormats;
    final durations = alephDurations;

    return Scaffold(
      backgroundColor: bg,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: sy(160)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: sy(15)),

            /// ================= UPLOAD VIDEO =================
            Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: sx(380)),
                child: gradientBorder(
                  radius: sx(15),
                  child: GestureDetector(
                    onTap: pickVideo, // 🔹 pick from device
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(
                        minHeight: 180,
                        maxHeight: 180,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            videoFile == null
                                ? 'Upload video here (optional)'
                                : 'Video selected: ${videoFile!.path.split('/').last}',
                            style: TextStyle(color: inactiveText, fontSize: sy(15)),
                          ),
                          SizedBox(height: sy(0)),
                          Image.asset(
                            'assets/icons/video_click.png',
                            width: sx(40),
                            height: sx(40),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: sy(15)),

            /// ================= UPLOAD IMAGE =================
            Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: sx(380)),
                child: gradientBorder(
                  radius: sx(15),
                  child: GestureDetector(
                    onTap: pickImage, // 🔹 pick from device
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(
                        minHeight: 180,
                        maxHeight: 180,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            imageFile == null
                                ? 'Upload image here (optional)'
                                : 'Image selected: ${imageFile!.path.split('/').last}',
                            style: TextStyle(color: inactiveText, fontSize: sy(15)),
                          ),
                          SizedBox(height: sy(0)),
                          Image.asset(
                            'assets/icons/image_click.png',
                            width: sx(40),
                            height: sx(40),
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
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    minHeight: 150,
                    maxHeight: 220,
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
                children: List.generate(formats.length, (i) {
                  return optionButton(
                    text: formats[i],
                    active: selectedFormat == i,
                    onTap: () => setState(() => selectedFormat = i),
                  );
                }),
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
                  Expanded(
                    child: GestureDetector(
                      onTap: onGenerate,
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
                            borderRadius: BorderRadius.circular(sy(50)),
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