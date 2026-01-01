import '../../../core/service/api_service.dart';
import '../model/video_response.dart';

class VideoRepository {
  final ApiService apiService;

  VideoRepository(this.apiService);

  Future<VideoResponse> getVideos() async {
    final response = await apiService.fetchVideos();

    if (response.isOk && response.body != null) {
      return VideoResponse.fromJson(response.body as Map<String, dynamic>);
    } else {
      throw Exception(response.statusText ?? 'Failed to load videos');
    }
  }
}
