import 'package:flutter/material.dart';
import '../data/models/post_model.dart';
import '../data/repository/post_repository.dart';

class PostController {
  final PostRepository _repository = PostRepository();

  Future<void> createPost({
    required String title,
    required String body,
    required BuildContext context,
    required Function(PostModel) onSuccess,
  }) async {
    try {
      final post = PostModel(title: title, body: body, userId: 1);
      final result = await _repository.createPost(post);
      
      onSuccess(result);
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Post created successfully')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }
}
