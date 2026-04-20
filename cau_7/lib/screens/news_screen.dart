import 'package:flutter/material.dart';
import '../data/models/news_model.dart';
import '../data/services/news_service.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final NewsService _newsService = NewsService();
  List<News> _newsList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
    });
    final data = await _newsService.fetchNews();
    setState(() {
      _newsList = data;
      _isLoading = false;
    });
  }

  Future<void> _onRefresh() async {
    final data = await _newsService.fetchNews();
    setState(() {
      _newsList = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tin tức - Pull to Refresh'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView.separated(
                itemCount: _newsList.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  final news = _newsList[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text('${news.id + 1}'),
                    ),
                    title: Text(
                      news.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      news.content,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () {
                      // Navigate to detail if needed
                    },
                  );
                },
              ),
            ),
    );
  }
}
