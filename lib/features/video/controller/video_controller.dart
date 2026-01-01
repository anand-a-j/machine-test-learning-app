import 'package:get/get.dart';

import '../data/video_repository.dart';
import '../model/video_response.dart';

class VideoController extends GetxController {
  final VideoRepository repository;

  VideoController(this.repository);

  final isLoading = true.obs;
  final errorMsg = ''.obs;
  final videoData = Rxn<VideoResponse>();

  @override
  void onInit() {
    super.onInit();
    fetchVideos();
  }

  Future<void> fetchVideos() async {
    try {
      isLoading(true);
      errorMsg('');
      videoData.value = await repository.getVideos();
    } catch (e) {
      errorMsg(e.toString());
    } finally {
      isLoading(false);
    }
  }
}
