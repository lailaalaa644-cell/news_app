class ArticleData {
  final String title;
  final String description;
  final String url;
  final String urlToImge;
  final String publishedAt;
  final String content;
  final String author;

  new({
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImge,
    required this.publishedAt,
    required this.content,
    required this.author,
  });
  factory ArticleData.fromJson(Map<String, dynamic> json) {
    return ArticleData(
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      url: json["url"] ?? "",
      urlToImge: json["urlToImage"] ?? "",
      publishedAt: json["publishedAt"] ?? "",
      content: json["content"] ?? "",
      author: json["author"] ?? "unknown",
    );
  }
}
