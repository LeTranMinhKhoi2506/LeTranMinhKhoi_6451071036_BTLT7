class News {
  final int id;
  final String title;
  final String content;

  News({required this.id, required this.title, required this.content});

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      content: json['body'] ?? '', // Mapping 'body' from JSONPlaceholder to 'content'
    );
  }
}
