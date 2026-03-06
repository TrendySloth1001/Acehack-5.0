import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../models/hello_response.dart';

class HelloRepository {
  final ApiClient _apiClient;

  HelloRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  Future<HelloResponse> getHello() async {
    final json = await _apiClient.get(ApiConstants.helloEndpoint);
    return HelloResponse.fromJson(json);
  }
}
