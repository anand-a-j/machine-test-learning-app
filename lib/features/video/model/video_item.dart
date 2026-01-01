class VideoItem {
  final int id;
  final String title;
  final String description;
  final String status; 
  final String icon;
  final String videoUrl;
  final bool hasPlayButton;

  VideoItem({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.icon,
    required this.videoUrl,
    required this.hasPlayButton,
  });

  factory VideoItem.fromJson(Map<String, dynamic> json) {
    return VideoItem(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      status: json['status'],
      icon: json['icon'],
      videoUrl: json['video_url'],
      hasPlayButton: json['has_play_button'],
    );
  }

  bool get isLocked => status == 'locked';
  bool get isCompleted => status == 'completed';
}
