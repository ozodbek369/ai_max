import 'package:flutter/material.dart';
import 'package:ai_max/modules/settings/settings_screen.dart';
import 'package:ai_max/modules/star/star_screen.dart';
import 'package:video_player/video_player.dart';         // video oynatish uchun
import 'package:http/http.dart' as http;                 // media yuklab olish
import 'package:permission_handler/permission_handler.dart'; // galereya ruxsatlari
import 'package:image_gallery_saver/image_gallery_saver.dart'; // galereyaga saqlash
import 'package:gallery_saver/gallery_saver.dart';
import 'dart:io'; // Video saqlash uchun File
import 'package:path_provider/path_provider.dart'; // temp directory                        // state management (agar ishlatilsa)

class UserMedia {
  final String type;
  final String url;
  final String? thumbnail;

  UserMedia({
    required this.type,
    required this.url,
    this.thumbnail,
  });
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  // ===== USER DATA =====
  final TextEditingController _usernameController =
      TextEditingController(text: "Enter your name");
  final FocusNode _usernameFocus = FocusNode();
  bool isEditingUsername = false;
  final String userUID = "UID: ##@%#";

  // ===== SELECTION STATE =====
  Set<int> selectedIndexes = {};
  bool selectionMode = false;

  // ===== UI STATE =====
  bool showImages = true;
  late ValueNotifier<int> currentIndex;

  // ===== DEMO CONTENT =====
  List<UserMedia> userMedia = [];

  @override
  void initState() {
    super.initState();
    currentIndex = ValueNotifier<int>(4);

    userMedia = [
      UserMedia(type: "image", url: "https://picsum.photos/400/400?1"),
      UserMedia(type: "image", url: "https://picsum.photos/400/400?2"),
      UserMedia(
        type: "video",
        url: "https://picsum.photos/400/400?3",
        thumbnail: "https://picsum.photos/400/400?3",
      ),
    ];
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _usernameFocus.dispose();
    currentIndex.dispose();
    super.dispose();
  }

  List<UserMedia> get filteredMedia {
    return userMedia
        .where((e) => showImages ? e.type == "image" : e.type == "video")
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    final sh = MediaQuery.of(context).size.height;

    double scaleW(double w) => w * sw / 402;
    double scaleH(double h) => h * sh / 874;

    return Scaffold(
      backgroundColor: const Color(0xFF0E101C),
      body: Stack(
        children: [

          // =================== SCROLL CONTENT ===================
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: scaleH(100)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ================= HEADER =================
                  SizedBox(
                    height: scaleH(140),
                    child: Stack(
                      children: [
                        // ===== AVATAR =====
                        Positioned(
                          top: scaleH(30),
                          left: scaleW(20),
                          child: Container(
                            width: scaleW(70),
                            height: scaleW(70),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade800,
                              border: Border.all(
                                color: const Color(0xFF49FFE9),
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.person,
                              size: scaleW(40),
                              color: Colors.white,
                            ),
                          ),
                        ),

                        // ===== USERNAME =====
                        Positioned(
                          top: scaleH(50),
                          left: scaleW(20 + 70 + 10),
                          child: Row(
                            children: [
                              SizedBox(
                                width: scaleW(180),
                                child: Focus(
                                  onFocusChange: (hasFocus) {
                                    if (!hasFocus) {
                                      setState(() {
                                        isEditingUsername = false;
                                      });
                                    }
                                  },
                                  child: TextField(
                                    controller: _usernameController,
                                    focusNode: _usernameFocus,
                                    enabled: isEditingUsername,
                                    maxLength: 20,
                                    style: TextStyle(
                                      fontSize: scaleW(18),
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                    decoration: InputDecoration(
                                      hintText: "Enter your name",
                                      hintStyle: TextStyle(
                                        color: Colors.grey.shade500,
                                        fontSize: scaleW(18),
                                      ),
                                      border: InputBorder.none,
                                      counterText: '',
                                      isDense: true,
                                    ),
                                    onSubmitted: (val) {
                                      setState(() {
                                        isEditingUsername = false;
                                      });
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(width: 5),
                              GestureDetector(
                                onTap: () {
                                  setState(() => isEditingUsername = true);
                                  Future.delayed(
                                    const Duration(milliseconds: 100),
                                    () => _usernameFocus.requestFocus(),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),

                        // ===== UID =====
                        Positioned(
                          top: scaleH(50 + 20 + 16),
                          left: scaleW(20 + 70 + 10),
                          child: Text(
                            userUID,
                            style: TextStyle(
                              fontSize: scaleW(13),
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF94978F),
                            ),
                          ),
                        ),

                        // ===== SETTINGS + STAR ICONS =====
                        Positioned(
                          top: scaleH(32),
                          right: scaleW(25),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() => isEditingUsername = true);
                                  Future.delayed(
                                    const Duration(milliseconds: 100),
                                    () => _usernameFocus.requestFocus(),
                                  );
                                },
                                child: Image.asset(
                                  "assets/icons/edit.png",
                                  width: scaleW(18),
                                  height: scaleW(18),
                                ),
                              ),
                              SizedBox(width: scaleW(20)),
                              GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const SettingsScreen()),
                                ),
                                child: Image.asset(
                                  "assets/icons/settings.png",
                                  width: scaleW(22),
                                  height: scaleW(22),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Positioned(
                          top: scaleH(32 + 22 + 15),
                          right: scaleW(25),
                          child: GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const StarScreen()),
                            ),
                            child: Image.asset(
                              "assets/icons/rate.png",
                              width: scaleW(24),
                              height: scaleW(24),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: scaleH(20)),

                  Container(
  width: double.infinity,
  height: scaleH(2),
  decoration: const BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xFFFF2CF7),
        Color(0xFFFB047B),
        Color(0xFFFF7EBC),
        Color(0x66FFFFFF),
        Color(0xFF49FFE9),
        Color(0xFF130EFF),
      ],
      stops: [0, 0.2, 0.37, 0.58, 0.73, 1],
    ),
  ),
),

SizedBox(height: scaleH(20)),

Padding(
  padding: EdgeInsets.symmetric(horizontal: scaleW(20)),
  child: Text(
    "Unlock Endless Perks - Get Your Subscription or Star Package for generations click star icon ^",
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: scaleW(16),
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
  ),
),

SizedBox(height: scaleH(20)),

Padding(
  padding: EdgeInsets.symmetric(horizontal: scaleW(13)),
  child: Row(
    children: [

      // ===== IMAGES BUTTON =====
      Expanded(
  child: GestureDetector(
    onTap: () {
      setState(() {
        showImages = true;
      });
    },
    child: Container(
      height: scaleH(40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(scaleW(30)),
        gradient: showImages
            ? const LinearGradient(
                colors: [
                  Color(0xFFFF2CF7),
                  Color(0xFFFB047B),
                  Color(0xFFFF7EBC),
                  Color(0x66FFFFFF),
                  Color(0xFF49FFE9),
                  Color(0xFF130EFF),
                ],
                stops: [0, 0.2, 0.37, 0.58, 0.73, 1],
              )
            : null,
        border: showImages
            ? null
            : Border.all(
                color: const Color(0xFF94978F),
                width: 1,
              ),
               boxShadow: showImages
            ? [
                BoxShadow(
                  color: const Color(0xFF0038FF).withOpacity(0.35),
                  offset: Offset(-scaleW(3), scaleH(3)),
                  blurRadius: 5,
                ),
                BoxShadow(
                  color: const Color(0xFFF8003B).withOpacity(0.35),
                  offset: Offset(scaleW(3), -scaleH(3)),
                  blurRadius: 5,
                ),
              ]
            : [],
      ),
      padding: const EdgeInsets.all(1), // stroke width W1
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0E101C),
          borderRadius: BorderRadius.circular(scaleW(30)),
        ),
        alignment: Alignment.center,
        child: Text(
          "Images",
          style: TextStyle(
            fontSize: scaleW(14),
            fontWeight: FontWeight.w600,
            color: showImages
                ? Colors.white
                : const Color(0xFF94978F),
          ),
        ),
      ),
    ),
  ),
),

      SizedBox(width: scaleW(10)),

      // ===== VIDEOS BUTTON =====
      Expanded(
  child: GestureDetector(
    onTap: () {
      setState(() {
        showImages = false;
      });
    },
    child: Container(
      height: scaleH(40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(scaleW(30)),
        gradient: !showImages
            ? const LinearGradient(
                colors: [
                  Color(0xFFFF2CF7),
                  Color(0xFFFB047B),
                  Color(0xFFFF7EBC),
                  Color(0x66FFFFFF),
                  Color(0xFF49FFE9),
                  Color(0xFF130EFF),
                ],
                stops: [0, 0.2, 0.37, 0.58, 0.73, 1],
              )
            : null,
        border: !showImages
            ? null
            : Border.all(
                color: const Color(0xFF94978F),
                width: 1,
              ),
               boxShadow: showImages
            ? [
                BoxShadow(
                  color: const Color(0xFF0038FF).withOpacity(0.35),
                  offset: Offset(-scaleW(3), scaleH(3)),
                  blurRadius: 5,
                ),
                BoxShadow(
                  color: const Color(0xFFF8003B).withOpacity(0.35),
                  offset: Offset(scaleW(3), -scaleH(3)),
                  blurRadius: 5,
                ),
              ]
            : [],
      ),
      padding: const EdgeInsets.all(1), // stroke width W1
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0E101C),
          borderRadius: BorderRadius.circular(scaleW(30)),
        ),
        alignment: Alignment.center,
        child: Text(
          "Videos",
          style: TextStyle(
            fontSize: scaleW(14),
            fontWeight: FontWeight.w600,
            color: !showImages
                ? Colors.white
                : const Color(0xFF94978F),
          ),
        ),
      ),
    ),
  ),
),
    ],
  ),
),

SizedBox(height: scaleH(11)),

Container(
  width: double.infinity,
  height: scaleH(2),
  decoration: const BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xFFFF2CF7),
        Color(0xFFFB047B),
        Color(0xFFFF7EBC),
        Color(0x66FFFFFF),
        Color(0xFF49FFE9),
        Color(0xFF130EFF),
      ],
      stops: [0, 0.2, 0.37, 0.58, 0.73, 1],
    ),
  ),
),

SizedBox(height: scaleH(5)),

                  // ================= GRID =================
                  Padding(
  padding: EdgeInsets.all(scaleW(10)),
  child: GridView.builder(
    physics: const NeverScrollableScrollPhysics(),
    shrinkWrap: true,
    itemCount: filteredMedia.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1,
    ),
    itemBuilder: (context, index) {
      final media = filteredMedia[index];

      return GestureDetector(
        onDoubleTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FullScreenMedia(media: media),
            ),
          );
        },
        onLongPress: () {
          setState(() {
            selectionMode = true;
            selectedIndexes.add(index);
          });
        },
        onTap: () {
          if (selectionMode) {
            setState(() {
              if (selectedIndexes.contains(index)) {
                selectedIndexes.remove(index);
              } else {
                if (selectedIndexes.length < 30) {
                  selectedIndexes.add(index);
                }
              }
              if (selectedIndexes.isEmpty) selectionMode = false;
            });
          }
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(scaleW(12)),
          child: Stack(
            children: [
              // ===== Real media (image yoki video) =====
              Positioned.fill(
                child: Image.network(
                  media.url, // thumbnail olib tashlandi
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(Icons.broken_image, color: Colors.grey),
                    );
                  },
                ),
              ),

              // ===== Video icon =====
              if (media.type == "video")
                const Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    color: Colors.white,
                    size: 40,
                  ),
                ),

              // ===== Selection overlay =====
              if (selectedIndexes.contains(index))
                Container(
                  color: Colors.black.withOpacity(0.5),
                  child: const Center(
                    child: Icon(Icons.check, color: Colors.white),
                  ),
                ),
            ],
          ),
        ),
      );
    },
  ),
),
                ],
              ),
            ),
          ),

          // ================= DELETE / CANCEL =================
          if (selectionMode)
            Positioned(
              bottom: 75,
              left: 13,
              right: 13,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        final itemsToDelete = selectedIndexes
                            .map((i) => filteredMedia[i])
                            .toList();

                        userMedia.removeWhere(
                            (e) => itemsToDelete.contains(e));

                        selectedIndexes.clear();
                        selectionMode = false;
                      });

                      // 🔌 BACKEND DELETE INTEGRATION HERE
                    },
                    child: Image.asset(
                      "assets/icons/delete.png",
                      width: 40,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndexes.clear();
                        selectionMode = false;
                      });
                    },
                    child: Image.asset(
                      "assets/icons/cancel.png",
                      width: 40,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class FullScreenMedia extends StatefulWidget {
  final UserMedia media;
  const FullScreenMedia({super.key, required this.media});

  @override
  State<FullScreenMedia> createState() => _FullScreenMediaState();
}

class _FullScreenMediaState extends State<FullScreenMedia> {
  VideoPlayerController? _videoController;
  bool _isVideo = false;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _isVideo = widget.media.type == "video";

    if (_isVideo) {
      _videoController!.initialize().then((_) {
  if (!mounted) return;

  setState(() {
    _isPlaying = true;
  });

  _videoController!.play();
  _videoController!.setLooping(true);
}).catchError((e) {
  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Video failed to load ❌")),
  );
        });
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  Future<void> _downloadMedia() async {
  try {
    var status = await Permission.photos.request();
    if (!status.isGranted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Permission denied ❌")),
      );
      return;
    }

    if (_isVideo) {
      final tempDir = await getTemporaryDirectory();
      final filePath =
          '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.mp4';

      final response = await http.get(Uri.parse(widget.media.url));

      if (response.statusCode != 200) {
        throw Exception("Download failed");
      }

      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes);

      await GallerySaver.saveVideo(file.path);
    } else {
      final response = await http.get(Uri.parse(widget.media.url));

      if (response.statusCode != 200) {
        throw Exception("Download failed");
      }

      await ImageGallerySaver.saveImage(
        response.bodyBytes,
        quality: 100,
        name: DateTime.now().millisecondsSinceEpoch.toString(),
      );
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Saved to gallery ✅")),
    );
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Download failed ❌")),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: _isVideo
    ? (_videoController != null &&
        _videoController!.value.isInitialized
                    ? GestureDetector(
                        onTap: () {
                          setState(() {
                            if (_videoController!.value.isPlaying) {
                              _videoController!.pause();
                              _isPlaying = false;
                            } else {
                              _videoController!.play();
                              _isPlaying = true;
                            }
                          });
                        },
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AspectRatio(
                              aspectRatio: _videoController!.value.aspectRatio,
                              child: VideoPlayer(_videoController!),
                            ),
                            if (!_isPlaying)
                              const Icon(
                                Icons.play_circle_fill,
                                color: Colors.white,
                                size: 60,
                              ),
                          ],
                        ),
                      )
                    : const CircularProgressIndicator())
                : Image.network(
                    widget.media.url,
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Icon(Icons.broken_image, color: Colors.grey),
                      );
                    },
                  ),
          ),

          // ===== BACK BUTTON =====
          Positioned(
            top: 40,
            right: 20,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Image.asset("assets/icons/back.png", width: 30),
            ),
          ),

          // ===== DOWNLOAD BUTTON =====
          Positioned(
            top: 40,
            left: 20,
            child: GestureDetector(
              onTap: _downloadMedia,
              child: Image.asset("assets/icons/download.png", width: 30),
            ),
          ),
        ],
      ),
    );
  }
}