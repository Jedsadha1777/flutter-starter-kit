class ArticleModel {
  final int id;
  final String title;
  final String excerpt;
  final String? content;
  final String? imageUrl;
  final bool isRead;
  final DateTime createdAt;

  ArticleModel({
    required this.id,
    required this.title,
    required this.excerpt,
    this.content,
    this.imageUrl,
    required this.isRead,
    required this.createdAt,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'],
      title: json['title'],
      excerpt: json['excerpt'] ?? '',
      content: json['content'],
      imageUrl: json['image_url'],
      isRead: json['is_read'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}