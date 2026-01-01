import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trogon_learning/core/constants/app_constants.dart';
import 'package:trogon_learning/core/extension/common.dart';

import '../../controller/onboarding_controller.dart';

class OnboardinButtons extends GetView<OnboardingController> {
  const OnboardinButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.onPrimary,
      child: Padding(
        padding: const EdgeInsets.all(AppConsts.pSide),
        child: SafeArea(
          child: Column(
            spacing: 15,
            mainAxisSize: MainAxisSize.min,
            children: [
              _NextButton(text: "Next", onTap: controller.next),
              _SkipButton(text: "Skip", onTap: controller.skip),
            ],
          ),
        ),
      ),
    );
  }
}

class _NextButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;

  const _NextButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 43,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: context.primary,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: Text(
            text,
            style: context.bodyLarge?.copyWith(
              fontSize: 17,
              letterSpacing: 0.8,
              color: context.onPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class _SkipButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;

  const _SkipButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Text(
          text,
          style: context.bodyLarge?.copyWith(
            fontSize: 17,
            letterSpacing: 0.8,
            color: context.primary,
          ),
        ),
      ),
    );
  }
}
