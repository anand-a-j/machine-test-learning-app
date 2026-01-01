import 'package:get/get.dart';

import '../../../core/service/api_service.dart';
import '../controller/home_controller.dart';
import '../data/home_repository.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService());
    Get.lazyPut<HomeRepository>(() => HomeRepository(Get.find(),),);
      Get.lazyPut<HomeController>(
      () => HomeController(Get.find<HomeRepository>()),
    );
   
  }
}
