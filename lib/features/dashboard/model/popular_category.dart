import 'package:trogon_learning/features/dashboard/model/course.dart';

class PopularCategory {
  final int id;
  final String name;
  final List<Course> courses;

  PopularCategory({
    required this.id,
    required this.name,
    required this.courses,
  });

  factory PopularCategory.fromJson(Map<String, dynamic> json) {
    return PopularCategory(
      id: json['id'],
      name: json['name'],
      courses: (json['courses'] as List)
          .map((e) => Course.fromJson(e))
          .toList(),
    );
  }
}
