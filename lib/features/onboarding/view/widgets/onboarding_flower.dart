import 'package:flutter/material.dart';
import 'package:trogon_learning/core/extension/common.dart';

import '../../../../core/constants/app_assets.dart';

class OnboardingFlower extends StatelessWidget {
  const OnboardingFlower({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 170,
      left: 0,
      right: 0,
      child: Container(
        height: 61,
        width: 61,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: context.primary,
          shape: BoxShape.circle,
          border: Border.all(width: 2, color: context.onPrimary),
        ),
        child: Center(child: Image.asset(AppAssets.flower)),
      ),
    );
  }
}
