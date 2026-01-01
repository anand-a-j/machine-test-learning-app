import 'package:flutter/material.dart';

mixin AppColorScheme {
  static const Color primary = Color(0XFF00ABBC);
  static const Color onPrimary = Color(0XFFFFFFFF); //  Pure White

  static const Color primaryContainer = Color(0XFFF5F5F5); //  Pure White

  static const Color primaryFixed = Color(0xffFDB918);

  static const Color secondary = Color(0XFF000000); // Pure Black

  static const Color error = Color(0XFFdc2b31); // Red

  static const Color surface = Color(0XFF2F2F2F);

  static const Color scaffoldBackgroundColor = Color(0XFFFFFFFF); // Pure Black



  // gradients
  static const Gradient onboardingGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [Color(0xFF00abbc), Color(0xFF027a86)],
  );

  static const Gradient activeCourseGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2E5F87), Color(0xFF2F49C8)],
  );

    static const Gradient videoPlayerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFFFFF), Color(0xFFDFFCFF)],
  );
}
