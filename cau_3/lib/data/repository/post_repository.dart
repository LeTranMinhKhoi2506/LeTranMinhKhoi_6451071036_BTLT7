import '../models/post_model.dart';
import '../services/api_service.dart';

class PostRepository {
  final ApiService _apiService = ApiService();

  Future<PostModel> createPost(PostModel post) {
    return _apiService.createPost(post);
  }
}
