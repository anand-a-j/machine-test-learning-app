class ActiveCourse {
  final String title;
  final int progress;
  final int completed;
  final int total;

  ActiveCourse({
    required this.title,
    required this.progress,
    required this.completed,
    required this.total,
  });

  factory ActiveCourse.fromJson(Map<String, dynamic> json) {
    return ActiveCourse(
      title: json['title'],
      progress: json['progress'],
      completed: json['tests_completed'],
      total: json['total_tests'],
    );
  }
}
