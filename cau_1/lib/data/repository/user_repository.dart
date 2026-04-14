import 'dart:convert';
import '../models/user_model.dart';
import '../services/user_api_service.dart';

class UserRepository {
  final UserApiService apiService = UserApiService();

  Future<List<UserModel>> fetchUsers() async {
    final response = await apiService.getUsers();

    if (response.statusCode == 200) {
      List<dynamic> jsonList = jsonDecode(response.body);

      List<UserModel> users = [];

      for (var item in jsonList) {
        users.add(UserModel.fromJson(item));
      }

      return users;
    } else {
      throw Exception(
        'Failed to load users. Status code: ${response.statusCode}',
      );
    }
  }

  Future<List<UserModel>> fetchUsersFromPlaceholder() async {
    final response = await apiService.getUsersFromPlaceholder();

    if (response.statusCode == 200) {
      List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((item) => UserModel.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
