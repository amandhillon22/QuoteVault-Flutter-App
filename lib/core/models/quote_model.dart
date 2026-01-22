class Quote {
  final String id;
  final String content;
  final String author;
  final String category;
  bool isFavorite;

  Quote({
    required this.id,
    required this.content,
    required this.author,
    required this.category,
    this.isFavorite = false,
  });

  factory Quote.fromJson(Map<String, dynamic> json, {List<String> favoriteIds = const []}) {
    return Quote(
      id: json['id'],
      content: json['content'],
      author: json['author'],
      category: json['category'],
      isFavorite: favoriteIds.contains(json['id']),
    );
  }
}