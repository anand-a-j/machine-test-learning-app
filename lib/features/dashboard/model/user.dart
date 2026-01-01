class User {
  final String name;
  final String greeting;
  final int streakDays;
  final String streakIcon;

  User({
    required this.name,
    required this.greeting,
    required this.streakDays,
    required this.streakIcon,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      greeting: json['greeting'],
      streakDays: json['streak']['days'],
      streakIcon: json['streak']['icon'],
    );
  }
}
