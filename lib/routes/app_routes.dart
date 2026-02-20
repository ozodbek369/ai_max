import 'package:ai_max/modules/AI/ai_screen.dart';
import 'package:ai_max/modules/explore/explore_screen.dart';
import 'package:ai_max/modules/home/home_screen.dart';
import 'package:ai_max/modules/generation/generation_screen.dart';
import 'package:ai_max/modules/profile/profile_screen.dart';
import 'package:get/get.dart';

class Routes {
  static const home = '/home';
  static const explore = '/explore';
  static const ai = '/ai';
  static const generate = '/generate';
  static const profile = '/profile';
}

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.home,
      page: () => HomeScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.explore,
      page: () => ExploreScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.ai,
      page: () => AiScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.generate,
      page: () => GenerationScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.profile,
      page: () => ProfileScreen(),
      transition: Transition.fadeIn,
    ),
  ];
}