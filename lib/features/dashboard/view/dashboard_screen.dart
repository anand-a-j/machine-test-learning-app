import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trogon_learning/core/components/bottomhalf_circle_clipper.dart';
import 'package:trogon_learning/core/extension/common.dart';
import 'package:trogon_learning/features/dashboard/view/widgets/dashboard_carousel.dart';
import 'package:trogon_learning/features/dashboard/view/widgets/dashboard_popular_courses.dart';
import 'package:trogon_learning/features/dashboard/view/widgets/dashboard_title.dart';

import '../controller/home_controller.dart';
import 'widgets/dashboard_active_course.dart';
import 'widgets/dashboard_user_greeting.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.errorMsg.isNotEmpty) {
        return Center(child: Text(controller.errorMsg.value));
      }

      final data = controller.homeData.value;
      if (data == null) {
        return const Center(child: Text('No data'));
      }

      final homeData = controller.homeData.value;

      return SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 300,
              child: Stack(
                children: [
                  ClipPath(
                    clipper: BottomHalfCircleClipper(),
                    child: Container(
                      color: context.primary,
                      height: 250,
                      child: Column(
                        children: [
                          const SizedBox(height: 54),
                          DashboardUserGreeting(homeData: homeData),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    top: 120,
                    left: 0,
                    right: 0,
                    child: DashboardCarousel(
                      heroBanners: homeData?.heroBanners ?? [],
                    ),
                  ),
                ],
              ),
            ),
            DashboardTitle(title: "Active Courses"),
            DashboardActiveCourse(activeCourse: homeData!.activeCourse),
            const SizedBox(height: 20),
            DashboardPopularCourses(popularCategory: homeData.popularCourses)
          ],
        ),
      );
    });
  }
}
