import 'package:trogon_learning/features/dashboard/model/active_course.dart';
import 'package:trogon_learning/features/dashboard/model/popular_category.dart';
import 'package:trogon_learning/features/dashboard/model/user.dart';

import 'hero_banner.dart';

class HomeResponse {
  final User user;
  final List<HeroBanner> heroBanners;
  final ActiveCourse activeCourse;
  final List<PopularCategory> popularCourses;

  HomeResponse({
    required this.user,
    required this.heroBanners,
    required this.activeCourse,
    required this.popularCourses,
  });

  factory HomeResponse.fromJson(Map<String, dynamic> json) {
    return HomeResponse(
      user: User.fromJson(json['user']),
      heroBanners: (json['hero_banners'] as List)
          .map((e) => HeroBanner.fromJson(e))
          .toList(),
      activeCourse: ActiveCourse.fromJson(json['active_course']),
      popularCourses: (json['popular_courses'] as List)
          .map((e) => PopularCategory.fromJson(e))
          .toList(),
    );
  }
}
