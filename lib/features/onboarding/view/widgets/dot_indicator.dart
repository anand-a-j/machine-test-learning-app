import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trogon_learning/core/extension/common.dart';

import '../../controller/onboarding_controller.dart';
import '../../data/onboarding_data.dart';

class DotIndicator extends GetView<OnboardingController> {
  const DotIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(onboardingData.length, (index) {
          final isActive = controller.currentIndex.value == index;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? context.primary : Colors.black.withValues(alpha: 0.5),
            ),
          );
        }),
      );
    });
  }
}
