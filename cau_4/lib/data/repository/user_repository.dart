import '../models/user_model.dart';
import '../services/api_service.dart';

class UserRepository {
  final ApiService _apiService = ApiService();

  Future<UserModel> getUser(int id) {
    return _apiService.getUser(id);
  }

  Future<UserModel> updateUser(UserModel user) {
    return _apiService.updateUser(user);
  }
}
