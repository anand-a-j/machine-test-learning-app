import 'package:flutter/material.dart';
import 'package:trogon_learning/core/constants/app_constants.dart';
import 'package:trogon_learning/core/extension/color_extension.dart';
import 'package:trogon_learning/core/extension/textstyle_extension.dart';
import 'package:trogon_learning/features/dashboard/model/popular_category.dart';

import 'dashboard_title.dart';

class DashboardPopularCourses extends StatefulWidget {
  const DashboardPopularCourses({super.key, required this.popularCategory});

  final List<PopularCategory> popularCategory;

  @override
  State<DashboardPopularCourses> createState() =>
      _DashboardPopularCoursesState();
}

class _DashboardPopularCoursesState extends State<DashboardPopularCourses> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashboardTitle(title: "Popular Courses", onTap: () {}),
        const SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppConsts.pSide),
          child: Wrap(
            spacing: 15,
            runSpacing: 15,
            crossAxisAlignment: WrapCrossAlignment.start,
            alignment: WrapAlignment.start,
            runAlignment: WrapAlignment.start,
            children: List.generate(widget.popularCategory.length, (index) {
              final category = widget.popularCategory[index];
              return Container(
                height: 40,

                constraints: BoxConstraints(maxWidth: 113),

                decoration: BoxDecoration(
                  color: index != 0
                      ? context.primary.withValues(alpha: 0.1)
                      : context.primary,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                  child: Text(
                    category.name,
                    style: context.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: index != 0 ? context.primary : context.onPrimary,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 15),
        GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: AppConsts.pSide),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 157 / 149,
          ),
          itemCount: widget.popularCategory.first.courses.length,
          itemBuilder: (context, index) {
            final course = widget.popularCategory.first.courses[index];
            return Stack(
              children: [
                Container(
                  height: 97,
                  width: 300,
                  decoration: BoxDecoration(
                    color: context.secondary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: NetworkImage(course.image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Transform.translate(
                    offset: Offset(0, -10),
                    child: Container(
                      height: 72,
                      width: 72,
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: context.onPrimary,
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 3.8,
                            offset: const Offset(0, 1.9),
                            color: context.secondary.withValues(alpha: 0.05),
                          ),
                          BoxShadow(
                            blurRadius: 6.65,
                            offset: const Offset(0, 6.5),
                            color: context.secondary.withValues(alpha: 0.05),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          spacing: 10,
                          children: [
                            Text(
                              course.title,
                              style: context.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Container(
                              height: 24,

                              decoration: BoxDecoration(
                                color: context.primary,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Center(
                                child: Text(
                                  course.action,
                                  style: context.bodySmall?.copyWith(
                                    color: context.onPrimary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
