import 'video_item.dart';

class VideoResponse {
  final String title;
  final List<VideoItem> videos;

  VideoResponse({required this.title, required this.videos});

  factory VideoResponse.fromJson(Map<String, dynamic> json) {
    return VideoResponse(
      title: json['videos']['title'],
      videos: (json['videos']['videos'] as List)
          .map((e) => VideoItem.fromJson(e))
          .toList(),
    );
  }
}
