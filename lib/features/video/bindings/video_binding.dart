import 'package:get/get.dart';

import '../../../core/service/api_service.dart';
import '../controller/video_controller.dart';
import '../data/video_repository.dart';

class VideoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService());
    Get.lazyPut<VideoRepository>(() => VideoRepository(Get.find()));
    Get.lazyPut<VideoController>(() => VideoController(Get.find()));
  }
}
