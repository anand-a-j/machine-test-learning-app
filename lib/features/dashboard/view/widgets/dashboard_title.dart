import 'package:flutter/material.dart';
import 'package:trogon_learning/core/constants/app_constants.dart';
import 'package:trogon_learning/core/extension/common.dart';

class DashboardTitle extends StatelessWidget {
  const DashboardTitle({super.key, required this.title, this.onTap});

  final String title;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConsts.pSide),
      child: Row(
        mainAxisAlignment: onTap == null
            ? MainAxisAlignment.start
            : MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: context.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
          ),
          if (onTap != null)
            GestureDetector(
              onTap: onTap,
              child: Text(
                "View all",
                style: context.bodySmall?.copyWith(
                  color: context.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
