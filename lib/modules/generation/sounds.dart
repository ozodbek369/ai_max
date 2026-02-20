import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class SoundsScreen extends StatefulWidget {
  const SoundsScreen({super.key});

  @override
  State<SoundsScreen> createState() => _SoundsScreenState();
}

class _SoundsScreenState extends State<SoundsScreen> {
  // ================= BASE SIZE =================
  final double baseW = 402;
  final double baseH = 874;

  double sx(double v, [double sw = 402]) => v * sw / baseW;
  double sy(double v, double sh) => v * sh / baseH;

  // ================= COLORS =================
  static const Color bg = Color(0xFF0E101C);
  static const Color inactiveText = Color(0xFF94978F);
  static const Color cardColor = Color(0xFF3B3B3B); // Upload & Prompt background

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

  // ================= STATE =================
  int selectedModel = 0; // 0=STS,1=TTS,2=TTSE
  int selectedDuration = 1; // default 10 sec
  bool isMale = true;

  File? pickedFile;
  String? pickedFileType;

  int stars = 0;

  // ================= VOICES =================
  final List<String> maleVoices = [
    'Arjun','Bernard','Billy','Mark','Clint','Chad','Elias','Elliot',
    'Grungle','Brodie','Kirk','Vincent','Frank','Benjamin','Tom'
  ];

  final List<String> femaleVoices = [
    'Maya','Serene','Mabel','Leslie','Eleanor','Sandra','Kylie','Lara',
    'Lisa','Marlene','Miriam','Paula','Rina','Ella','Kiana'
  ];

  String? selectedVoice; // OPTIONAL

  final durations = ['5', '10', '15', '20', '25', '30'];

  final TextEditingController promptCtrl = TextEditingController();
  int promptCount = 0;

   // ================= PRICING =================
  void calculateStars() {
    if (selectedModel == 0) {
      stars = (selectedDuration + 1) * 4;
    } else if (selectedModel == 1) {
      if (promptCount <= 250) stars = 5;
      else if (promptCount <= 500) stars = 10;
      else if (promptCount <= 750) stars = 15;
      else stars = 40;
    } else {
      stars = (selectedDuration + 1) * 5;
    }
  }

  
  // ================= ERROR =================
  void showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }

  // ================= FILE PICK =================
  Future<void> pickFile() async {
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'wav', 'mp4', 'mov'],
    );
    if (res == null) return;

    final file = File(res.files.single.path!);
    final sizeMB = file.lengthSync() / (1024 * 1024);
    final ext = res.files.single.extension ?? '';

    if ((ext == 'mp3' || ext == 'wav') && sizeMB > 8) {
      showError('Audio max 16MB');
      return;
    }
    if ((ext == 'mp4' || ext == 'mov') && sizeMB > 32) {
      showError('Video max 64MB');
      return;
    }

    setState(() {
      pickedFile = file;
      pickedFileType = ext;
    });
  }

 // ================= GENERATE =================
  void onGenerate() {
    if (selectedModel != 0 && promptCtrl.text.trim().isEmpty) {
      showError('Prompt yozilishi shart');
      return;
    }

    if (selectedModel == 0 && pickedFile == null) {
      showError('Audio yoki Video yuklang');
      return;
    }

    calculateStars();

    debugPrint({
      'model': selectedModel,
      'prompt': promptCtrl.text,
      'duration': durations[selectedDuration],
      'voice': selectedModel == 2 ? null : selectedVoice,
      'stars': stars,
    }.toString());

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Generation started · $stars ⭐')),
    );
  }

  // ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    final sh = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: sy(120, sh)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: sy(18, sh)),

              /// ================= MODEL SELECT =================
              Padding(
                padding: EdgeInsets.symmetric(horizontal: sx(11, sw)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    modelTab('STS-v2', 0, sw, sh),
                    modelTab('TTS-v2', 1, sw, sh),
                    modelTab('TTSE-v2', 2, sw, sh),
                  ],
                ),
              ),

              SizedBox(height: sy(15, sh)),

              /// ================= STS =================
              if (selectedModel == 0) ...[
                uploadCard(sw, sh),
                SizedBox(height: sy(15, sh)),
                voiceSelector(sw, sh),
                SizedBox(height: sy(15, sh)),
                durationSection(sw, sh),
                SizedBox(height: sy(20, sh)),
                generateButton(sw, sh),
              ],

              /// ================= TTS =================
              if (selectedModel == 1) ...[
                promptSection(sw, sh, maxLength: 1000),
                SizedBox(height: sy(15, sh)),
                voiceSelector(sw, sh),
                SizedBox(height: sy(15, sh)),
                generateButton(sw, sh),
              ],

              /// ================= TTSE =================
              if (selectedModel == 2) ...[
                promptSection(sw, sh, maxLength: 3000),
                SizedBox(height: sy(15, sh)),
                durationSection(sw, sh),
                SizedBox(height: sy(20, sh)),
                generateButton(sw, sh),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // ================= MODEL TAB =================
  Widget modelTab(String text, int index, double sw, double sh) {
    final active = selectedModel == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedModel = index;
          calculateStars();
        });
      },
      child: Container(
        width: sx(120, sw),
        height: sy(50, sh),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.all(1),
        child: Container(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: active ? Colors.white : inactiveText,
              fontSize: sy(14, sh),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  // ================= UPLOAD CARD =================
Widget uploadCard(double sw, double sh) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: sx(11, sw)),
    child: GestureDetector(
      onTap: pickFile, // Fayl tanlash funksiyasi
      child: Container(
        width: sx(380, sw),
        height: sy(180, sh),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(15),
        ),
        padding: const EdgeInsets.all(1),
        child: Container(
          decoration: BoxDecoration(
            color: cardColor, // Upload card background
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/icons/upload_file.png',
                  width: sx(24, sw),
                  height: sy(24, sh),
                ),
                SizedBox(height: sy(10, sh)),
                Text(
                  pickedFile == null
                      ? 'Upload Audio or Video'
                      : 'Uploaded: ${pickedFile!.path.split('/').last}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: sy(14, sh),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

  // ================= PROMPT SECTION =================
  Widget promptSection(double sw, double sh, {required int maxLength}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle('Prompt', sw, sh),
        SizedBox(height: sy(10, sh)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: sx(11, sw)),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: sx(380, sw),
            constraints: BoxConstraints(
              minHeight: sy(180, sh),
              maxHeight: sy(400, sh),
            ),
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(15),
            ),
            padding: const EdgeInsets.all(1),
            child: Container(
              decoration: BoxDecoration(
                color: cardColor, // Prompt background
                borderRadius: BorderRadius.circular(15),
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        12, 12, 12, 12), // so‘z boshlanishi 12 px
                    child: TextField(
                      controller: promptCtrl,
                      maxLength: maxLength,
                      maxLines: null,
                      onChanged: (v) {
                        setState(() {
                          promptCount = v.length;
                          calculateStars();
                        });
                      },
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: sy(15, sh),
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        counterText: '',
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: sy(6, sh),
                    right: sx(12, sw),
                    child: Text(
                      '$promptCount/$maxLength',
                      style: TextStyle(
                        fontSize: sy(10, sh),
                        color: inactiveText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

/// ================= VOICE SELECTOR =================
Widget voiceSelector(double sw, double sh) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: sx(20, sw)),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // ================= MALE =================
        Container(
          width: sx(150, sw),
          height: sy(50, sh),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.all(1),
          child: Container(
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(30),
            ),
            alignment: Alignment.center,
            child: PopupMenuButton<String>(
              onSelected: (val) {
                setState(() {
                  isMale = true;
                  selectedVoice = val;
                });
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: sx(12, sw)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isMale
                          ? (selectedVoice ?? maleVoices[0])
                          : maleVoices[0],
                      style: TextStyle(
                        color: isMale ? Colors.white : inactiveText,
                        fontSize: sy(14, sh),
                      ),
                    ),
                    Icon(
                      Icons.arrow_drop_down,
                      color: isMale ? Colors.white : inactiveText,
                    ),
                  ],
                ),
              ),
              itemBuilder: (context) {
                return maleVoices
                    .map(
                      (v) => PopupMenuItem<String>(
                        value: v,
                        child: Text(v),
                      ),
                    )
                    .toList();
              },
            ),
          ),
        ),

        // ================= ICON =================
        Padding(
          padding: EdgeInsets.symmetric(horizontal: sx(10, sw)),
          child: Image.asset(
            'assets/icons/sound_person.png',
            width: sx(30, sw),
            height: sy(30, sh),
          ),
        ),

        // ================= FEMALE =================
        Container(
          width: sx(150, sw),
          height: sy(50, sh),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.all(1),
          child: Container(
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(30),
            ),
            alignment: Alignment.center,
            child: PopupMenuButton<String>(
              onSelected: (val) {
                setState(() {
                  isMale = false;
                  selectedVoice = val;
                });
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: sx(12, sw)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      !isMale
                          ? (selectedVoice ?? femaleVoices[0])
                          : femaleVoices[0],
                      style: TextStyle(
                        color: !isMale ? Colors.white : inactiveText,
                        fontSize: sy(14, sh),
                      ),
                    ),
                    Icon(
                      Icons.arrow_drop_down,
                      color: !isMale ? Colors.white : inactiveText,
                    ),
                  ],
                ),
              ),
              itemBuilder: (context) {
                return femaleVoices
                    .map(
                      (v) => PopupMenuItem<String>(
                        value: v,
                        child: Text(v),
                      ),
                    )
                    .toList();
              },
            ),
          ),
        ),
      ],
    ),
  );
}

  Widget voiceButton(String text, bool male, double sw, double sh) {
    final active = isMale == male;
    return GestureDetector(
      onTap: () => setState(() => isMale = male),
      child: Container(
        width: sx(150, sw),
        height: sy(50, sh),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.all(1),
        child: Container(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: active ? Colors.white : inactiveText,
              fontSize: sy(14, sh),
            ),
          ),
        ),
      ),
    );
  }

  // ================= DURATION SECTION =================
  Widget durationSection(double sw, double sh) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle('Duration', sw, sh),
        SizedBox(height: sy(7, sh)),
        Padding(
          padding: EdgeInsets.only(left: sx(15, sw)),
          child: Wrap(
            spacing: sx(7, sw),
            runSpacing: sy(7, sh),
            children: List.generate(durations.length, (i) {
              return optionButton(
                text: '${durations[i]} sec',
                active: selectedDuration == i,
                onTap: () {
                  setState(() {
                    selectedDuration = i;
                    calculateStars();
                  });
                },
                sw: sw,
                sh: sh,
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget optionButton({
    required String text,
    required bool active,
    required VoidCallback onTap,
    required double sw,
    required double sh,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(1),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: sx(14, sw), vertical: sy(8, sh)),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            text,
            style: TextStyle(color: active ? Colors.white : inactiveText, fontSize: sy(12, sh)),
          ),
        ),
      ),
    );
  }

// ================= GENERATE BUTTON =================
Widget generateButton(double sw, double sh) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: sx(11, sw)),
    child: GestureDetector(
      onTap: onGenerate,
      child: Container(
        width: sx(380, sw),
        height: sy(50, sh),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(50),

          // ✅ SHADOW TO‘G‘RI JOYI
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
        padding: const EdgeInsets.all(1),
        child: Container(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(50),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Generate for $stars',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: sy(15, sh),
                ),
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
  );
}

  // ================= SECTION TITLE =================
  Widget sectionTitle(String text, double sw, double sh) {
    return Padding(
      padding: EdgeInsets.only(left: sx(15, sw)),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: sy(14, sh),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}