import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

class UserRepository {
  final ApiClient _apiClient;

  UserRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  Future<List<User>> getUsers() async {
    final json = await _apiClient.get(ApiConstants.usersEndpoint);
    final list = json['data'] as List<dynamic>;
    return list.map((e) => User.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<User> createUser({required String name, required String email}) async {
    final json = await _apiClient.post(ApiConstants.usersEndpoint, {
      'name': name,
      'email': email,
    });
    return User.fromJson(json['data'] as Map<String, dynamic>);
  }

  Future<void> deleteUser(int id) async {
    await _apiClient.delete('${ApiConstants.usersEndpoint}/$id');
  }
}
