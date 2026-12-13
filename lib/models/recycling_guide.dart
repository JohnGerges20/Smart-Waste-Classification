class RecyclingGuide {
  final String title;
  final String description;
  final String extract;
  final String? imageUrl;
  final String? articleUrl;

  const RecyclingGuide({
    required this.title,
    required this.description,
    required this.extract,
    this.imageUrl,
    this.articleUrl,
  });

  factory RecyclingGuide.fromJson(Map<String, dynamic> json) {
    return RecyclingGuide(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      extract: json['extract'] ?? '',
      imageUrl: json['thumbnail']?['source'],
      articleUrl: json['content_urls']?['desktop']?['page'],
    );
  }
}
