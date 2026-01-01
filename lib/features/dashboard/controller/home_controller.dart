import 'package:get/get.dart';

import '../data/home_repository.dart';
import '../model/home_response.dart';

class HomeController extends GetxController {
  final HomeRepository repository;

  HomeController(this.repository);

  final homeData = Rxn<HomeResponse>();
  final isLoading = false.obs;
  final isError = false.obs;
  final errorMsg = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHome();
  }

  Future<void> fetchHome() async {
    try {
      isLoading(true);
      isError(false);
      final data = await repository.getHome();
      homeData.value = data;
    } catch (e) {
      isError(true);
      errorMsg.value = e.toString();
    } finally {
      isLoading(false);
    }
  }
}
