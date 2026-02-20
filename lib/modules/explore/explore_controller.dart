import 'dart:math';
import 'package:get/get.dart';

class ExploreController extends GetxController {
  /// ================= RANDOM =================
  final Random _rnd = Random();

  /// ================= VIDEO CATEGORY =================
  final Map<String, List<String>> videoPromptsByCategory = {
  "Dynamic Nature": [
    "Camera slowly moving through forest while leaves sway in the wind, natural light, realistic motion",
    "Water flowing rapidly down a mountain river, cinematic drone shot",
    "Time-lapse of clouds rolling over hills, dramatic sky",
    "Tall grass moving gently in sunset wind, calm atmosphere",
    "Ocean waves crashing against rocks, slow motion, detailed water physics",
  ],

  "Futuristic City Life": [
    "Flying cars passing between skyscrapers, smooth camera pan, night neon city",
    "Crowded futuristic street with hologram ads and moving people",
    "Drone shot above futuristic city at sunrise",
    "Robots and humans walking together in modern city",
    "Rainy cyberpunk city street with reflections and moving traffic",
  ],

  "Slice of Life": [
    "Morning routine in a small apartment, soft natural light",
    "Person walking through busy street, handheld camera feel",
    "Coffee being prepared in slow motion, cozy mood",
    "Window view of city life passing by",
    "Evening calm room with moving curtains and sunset light",
  ],

  "Travel Vlog": [
    "Fast-paced travel montage of streets, food, people",
    "POV walking through foreign city market",
    "Drone shot over mountains transitioning to beach",
    "Train window view moving through countryside",
    "Backpacker walking toward horizon, cinematic wide shot",
  ],

  "Fantasy Scene": [
    "Glowing portal opening in dark fantasy forest",
    "Floating islands slowly moving in the sky",
    "Magical energy swirling around ancient ruins",
    "Dragon flying across misty mountains",
    "Fantasy city lights turning on at night",
  ],

  "Technology & AI": [
    "Streams of digital data flowing through dark space",
    "Humanoid robot activating and opening eyes",
    "AI core glowing and pulsing with energy",
    "Futuristic lab with holographic screens in motion",
    "Abstract visualization of neural network forming",
  ],

  "Motivational": [
    "Person running at sunrise, slow motion, inspirational mood",
    "Climber reaching mountain peak, wide cinematic shot",
    "Empty road stretching forward, camera moving ahead",
    "Silhouette walking toward bright horizon",
    "City waking up in early morning light",
  ],

  "Game Trailer": [
    "Warrior drawing sword, dramatic lighting, slow motion",
    "Fast-cut battle scene with explosive effects",
    "Hero walking toward enemy base, cinematic camera",
    "Magic spell charging in character’s hands",
    "Dark dungeon exploration with torchlight movement",
  ],

  "Fashion Video": [
    "Model walking toward camera in slow motion",
    "Close-up shots of fabric moving in wind",
    "Fashion pose changes with smooth transitions",
    "Studio fashion shoot with dramatic light shifts",
    "Urban fashion walk through city street",
  ],

  "Space Journey": [
    "Spaceship flying through asteroid field",
    "Astronaut slowly rotating in zero gravity",
    "Warp speed travel through stars",
    "Camera orbiting a colorful alien planet",
    "Spaceship landing on unknown planet surface",
  ],

  "Architecture Timelapse": [
    "City skyline time-lapse from day to night",
    "Sun shadows moving across modern building",
    "People flowing in and out of large building",
    "Construction site evolving over time",
    "Interior light changing throughout the day",
  ],

  "Abstract Art Video": [
    "Abstract colors flowing like liquid paint",
    "Light particles moving with emotional rhythm",
    "Slow transformation of shapes into symbols",
    "Surreal dream-like motion with soft transitions",
    "Ink spreading in water, artistic slow motion",
  ],
};

  /// ================= IMAGE CATEGORY (UPDATED) =================
  final Map<String, List<String>> imagePromptsByCategory = {
    "Nature": [
      "Wide mountain landscape covered in snow, dramatic cloudy sky, cold atmosphere, ultra realistic photography",
      "Tropical jungle with sunlight rays through dense trees, misty air, vibrant green colors",
      "Desert scene with sand dunes at sunset, warm tones, cinematic wide angle",
      "Peaceful lake surrounded by autumn forest, reflection on water, soft lighting",
      "Rocky coastline with powerful ocean waves, stormy weather, high detail realism",
    ],

    "Futuristic City": [
      "Mega futuristic city floating above clouds, white and gold buildings, sci-fi utopia",
      "Dark cyberpunk city alley, neon signs, rainy night, gritty atmosphere",
      "High-tech city powered by solar towers, daylight, clean futuristic design",
      "Abandoned futuristic city overtaken by nature, vines on skyscrapers",
      "Underwater futuristic city with glowing buildings and glass domes",
    ],

    "Portrait": [
      "Close-up portrait of an elderly man, deep wrinkles, emotional eyes, black background",
      "Young girl laughing naturally, outdoor light, candid photography style",
      "Stylish portrait with dramatic side lighting, dark shadows, studio setup",
      "Portrait with colorful paint splashes on face, artistic fashion style",
      "Soft pastel portrait, calm expression, dreamy atmosphere",
    ],

    "Fantasy World": [
      "Ancient fantasy kingdom built on giant trees, golden sunlight",
      "Dark fantasy land with red sky, black mountains, mysterious mood",
      "Fantasy village glowing at night with magical lanterns",
      "Epic fantasy battlefield with dragons flying in the sky",
      "Peaceful fantasy meadow with glowing flowers and butterflies",
    ],

    "Anime": [
      "Anime school character standing on rooftop at sunset",
      "Anime warrior girl with sword, wind blowing hair, dramatic pose",
      "Cute anime character in chibi style, bright colors",
      "Dark anime character with glowing eyes, night background",
      "Anime character walking alone in rainy city street",
    ],

    "Minimalism": [
      "Minimalist landscape with single tree on white background",
      "Abstract minimalist poster using two colors only",
      "Simple geometric shapes forming modern composition",
      "Minimalist face illustration with clean lines",
      "Minimalist room interior, empty space, soft shadows",
    ],

    "Technology / AI": [
      "Human brain connected with digital circuits, AI concept art",
      "Futuristic robot hand touching human hand",
      "Abstract AI visualization with glowing data streams",
      "Humanoid robot sitting and thinking, philosophical mood",
      "Artificial intelligence core glowing inside glass sphere",
    ],

    "Game Character": [
      "Medieval knight with heavy armor, battle-ready stance",
      "Sci-fi soldier holding laser weapon, futuristic armor",
      "Stealth assassin character in dark hood",
      "Fantasy mage with glowing magic staff",
      "Post-apocalyptic survivor character with rugged outfit",
    ],

    "Space": [
      "Astronaut floating alone in deep space",
      "Colorful nebula forming abstract shapes",
      "Alien planet with two suns in the sky",
      "Spaceship traveling through hyperspace",
      "View of Earth from the Moon surface",
    ],

    "Fashion": [
      "Avant-garde fashion outfit, bold shapes, studio background",
      "Street fashion photoshoot, urban style",
      "Elegant evening dress with dramatic lighting",
      "Futuristic fashion model wearing metallic clothing",
      "Casual lifestyle fashion portrait, natural light",
    ],

    "Architecture": [
      "Modern house in forest, glass walls, minimal design",
      "Ancient stone temple ruins, historical atmosphere",
      "Futuristic skyscraper with curved design",
      "Traditional village houses with warm colors",
      "Luxury villa overlooking the ocean",
    ],

    "Art Painting": [
      "Impressionist painting of city street, loose brush strokes",
      "Surreal art with floating objects and dream logic",
      "Classic renaissance style portrait painting",
      "Abstract expressionist artwork with strong emotions",
      "Watercolor painting of peaceful countryside",
    ],
  };

  /// ================= CURRENT SHOWN =================
  final RxList<String> currentVideoPrompts = <String>[].obs;
  final RxList<String> currentImagePrompts = <String>[].obs;

  /// ================= LIFE CYCLE =================
  @override
  void onInit() {
    refreshPrompts();
    super.onInit();
  }

  /// ================= LOGIC =================
  List<String> _pickRandomFromMap(
    Map<String, List<String>> source,
    int count,
  ) {
    final all = source.values.expand((e) => e).toList();
    all.shuffle(_rnd);
    return all.take(count).toList();
  }

  void refreshPrompts() {
    currentVideoPrompts.value =
        _pickRandomFromMap(videoPromptsByCategory, 8);

    currentImagePrompts.value =
        _pickRandomFromMap(imagePromptsByCategory, 8);
  }

  /// ================= FUTURE READY =================
  Future<void> loadFromApi() async {
    // TODO: backend integration
  }
}