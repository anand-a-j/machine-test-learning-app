import '../../../core/service/api_service.dart';
import '../model/home_response.dart';

class HomeRepository {
  final ApiService apiService;

  HomeRepository(this.apiService);

  Future<HomeResponse> getHome() async {
    final response = await apiService.fetchHome();

    if (response.isOk && response.body != null) {
      return HomeResponse.fromJson(response.body as Map<String, dynamic>);
    } else {
      throw Exception(response.statusText ?? 'Failed to load home data');
    }
  }
}
