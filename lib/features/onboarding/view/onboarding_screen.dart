import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trogon_learning/core/components/tophalf_circle_clipper.dart';

import 'package:trogon_learning/core/extension/common.dart';
import 'package:trogon_learning/core/theme/app_color_scheme.dart';
import 'package:trogon_learning/features/onboarding/view/widgets/onboardin_buttons.dart';
import 'package:trogon_learning/features/onboarding/view/widgets/onboarding_flower.dart';

import '../controller/onboarding_controller.dart';
import '../data/onboarding_data.dart';
import 'widgets/dot_indicator.dart';

class OnboardingScreen extends GetView<OnboardingController> {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(gradient: AppColorScheme.onboardingGradient),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                itemCount: onboardingData.length,
                onPageChanged: controller.onPageChanged,
                itemBuilder: (_, index) {
                  final data = onboardingData[index];
                  return Stack(
                    children: [
                      Center(
                        child: Image.asset(data.imageUrl, fit: BoxFit.contain),
                      ),

                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: ClipPath(
                          clipper: TopHalfCircleClipper(),
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(24, 46, 24, 24),
                            color: context.onPrimary,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  data.title,
                                  textAlign: TextAlign.center,
                                  style: context.titleMedium?.copyWith(
                                    letterSpacing: 0.8,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  data.subTitle,
                                  textAlign: TextAlign.center,
                                  style: context.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: context.surface,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                const DotIndicator(),
                              ],
                            ),
                          ),
                        ),
                      ),
                     OnboardingFlower(),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const OnboardinButtons(),
    );
  }
}
