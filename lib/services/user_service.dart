import '../core/api_client.dart';
import '../core/api_endpoints.dart';
import '../models/user_model.dart';

class UserService {
  final ApiClient _client = ApiClient();

  /// GET all users
  Future<List<UserModel>> getAll() async {
    final data = await _client.get(ApiEndpoints.users);
    if (data is List) {
      return data
          .map((e) => UserModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    return [];
  }

  /// GET single user
  Future<UserModel> getById(int id) async {
    final data = await _client.get(ApiEndpoints.userById(id));
    return UserModel.fromJson(Map<String, dynamic>.from(data));
  }

  /// POST create user
  Future<UserModel> create(String name, String email) async {
    final data = await _client.post(
      ApiEndpoints.users,
      data: {'name': name, 'email': email},
    );
    return UserModel.fromJson(Map<String, dynamic>.from(data));
  }

  /// PUT full update
  Future<UserModel> update(int id, String name, String email) async {
    final data = await _client.put(
      ApiEndpoints.userById(id),
      data: {'name': name, 'email': email},
    );
    return UserModel.fromJson(Map<String, dynamic>.from(data));
  }

  /// PATCH partial update
  Future<UserModel> patch(int id, Map<String, dynamic> changes) async {
    final data = await _client.patch(
      ApiEndpoints.userById(id),
      data: changes,
    );
    return UserModel.fromJson(Map<String, dynamic>.from(data));
  }

  /// DELETE user
  Future<void> delete(int id) async {
    await _client.delete(ApiEndpoints.userById(id));
  }
}