import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../utils/constants.dart';
import '../models/post_model.dart';

class ApiService {
  Future<PostModel> createPost(PostModel post) async {
    final response = await http.post(
      Uri.parse('${AppConstants.baseUrl}/posts'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(post.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      print('Response from server: ${response.body}');
      return PostModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create post. Status code: ${response.statusCode}');
    }
  }
}
