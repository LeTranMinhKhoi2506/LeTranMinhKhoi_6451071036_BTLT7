import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../utils/constants.dart';
import '../models/news_model.dart';

class NewsService {
  Future<List<News>> fetchNews() async {
    final response = await http.get(
      Uri.parse('${AppConstants.baseUrl}/posts'),
    );

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.take(1000).map((dynamic item) => News.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load news');
    }
  }
}
