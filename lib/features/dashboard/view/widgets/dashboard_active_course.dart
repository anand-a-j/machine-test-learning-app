import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trogon_learning/core/constants/app_constants.dart';
import 'package:trogon_learning/core/extension/common.dart';
import 'package:trogon_learning/features/dashboard/model/active_course.dart';

import '../../../../core/theme/app_color_scheme.dart';
import '../../../../routes/app_routes.dart';

class DashboardActiveCourse extends StatelessWidget {
  const DashboardActiveCourse({super.key, required this.activeCourse});

  final ActiveCourse activeCourse;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 108,
      margin: const EdgeInsets.only(
        top: 15,
        left: AppConsts.pSide,
        right: AppConsts.pSide,
      ),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: AppColorScheme.activeCourseGradient,
      ),
      child: Row(
        spacing: 20,
        children: [
          ProgressCircle(progress: activeCourse.progress.toDouble()),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                activeCourse.title,
                style: context.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: context.onPrimary,
                ),
              ),
              Text(
                "${activeCourse.completed}/${activeCourse.total} Tests",
                style: context.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: context.onPrimary,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 10,
                children: [
                  _CourseActionButton(title: "Continue >>>", onTap: () {
                    Get.toNamed(AppRoutes.videos);
                  }),
                  _CourseActionButton(title: "Shift Course", onTap: () {}),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CourseActionButton extends StatelessWidget {
  const _CourseActionButton({required this.title, this.onTap});

  final String title;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(maxWidth: 93),
        height: 26,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: context.primary,
        ),
        child: Center(
          child: Text(
            title,
            style: context.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.onPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class ProgressCircle extends StatelessWidget {
  final double progress;

  const ProgressCircle({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final value = (progress / 100).clamp(0.0, 1.0);

    return SizedBox(
      height: 65,
      width: 65,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            height: 55,
            width: 55,
            child: CircularProgressIndicator(
              value: value,
              strokeWidth: 6,
              backgroundColor: context.onPrimary,
              valueColor: AlwaysStoppedAnimation(AppColorScheme.primaryFixed),
            ),
          ),

          Text(
            '${progress.toInt()}%',
            style: context.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColorScheme.primaryFixed,
            ),
          ),
        ],
      ),
    );
  }
}
