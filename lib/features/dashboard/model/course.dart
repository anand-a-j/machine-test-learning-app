class Course {
  final int id;
  final String title;
  final String image;
  final String action;

  Course({
    required this.id,
    required this.title,
    required this.image,
    required this.action,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      action: json['action'],
    );
  }
}
