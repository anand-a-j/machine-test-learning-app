import 'package:get/get_navigation/get_navigation.dart';
import 'package:trogon_learning/features/dashboard/binding/home_binding.dart';
import 'package:trogon_learning/features/home/view/screen/home_screen.dart';
import 'package:trogon_learning/features/onboarding/binding/onboarding_binding.dart';
import 'package:trogon_learning/features/video/bindings/video_binding.dart';
import 'package:trogon_learning/features/video/view/video_screen.dart';
import 'package:trogon_learning/routes/app_routes.dart';

import '../features/onboarding/view/onboarding_screen.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
     GetPage(
      name: AppRoutes.videos,
      page: () => const VideoScreen(),
      binding: VideoBinding(),
    ),
  ];
}
