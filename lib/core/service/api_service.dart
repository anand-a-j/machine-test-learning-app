import 'package:get/get_connect/connect.dart';
import 'package:trogon_learning/core/constants/app_constants.dart';

class ApiService extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl =  AppConsts.baseUrl;
    httpClient.timeout = const Duration(seconds: 15);
    super.onInit();
  }

  Future<Response> fetchHome() => get('home.php');
  Future<Response> fetchVideos() => get('video_details.php');
}
