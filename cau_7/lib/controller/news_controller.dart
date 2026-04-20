import '../data/models/news_model.dart';
import '../data/services/news_service.dart';

class NewsController {
  final NewsService _newsService = NewsService();
  List<News> newsList = [];
  bool isLoading = false;

  Future<void> loadNews() async {
    isLoading = true;
    try {
      newsList = await _newsService.fetchNews();
    } catch (e) {
      // Handle error
    } finally {
      isLoading = false;
    }
  }

  Future<void> refreshNews() async {
    try {
      newsList = await _newsService.fetchNews();
    } catch (e) {
      // Handle error
    }
  }
}
