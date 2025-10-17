class ArticleModel {
  final String? image;
  final String? title;
  final String? subtitel;

  ArticleModel({
    required this.image,
    required this.title,
    required this.subtitel,
  });

  // Constructor لتحويل JSON إلى ArticleModel
  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      image: json['urlToImage'] ?? 'no image',
      title: json['title'] ?? 'no title',
      subtitel: json['description'] ?? 'no description',
    );
  }
}
