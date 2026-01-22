class Quote {
  final String id;
  final String content;
  final String author;
  final String category;
  final DateTime createdAt;
  // This field is for UI state, not directly from the quotes table
  final bool isFavorite;

  Quote({
    required this.id,
    required this.content,
    required this.author,
    required this.category,
    required this.createdAt,
    this.isFavorite = false,
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      id: json['id'] as String,
      content: json['content'] as String,
      author: json['author'] as String,
      // Handle potential nulls if schema allows, though usually text is not null
      category: json['category'] as String? ?? 'General',
      createdAt: DateTime.parse(json['created_at'] as String),
      // We might populate isFavorite later or via a join
      isFavorite: false, 
    );
  }

  Quote copyWith({
    String? id,
    String? content,
    String? author,
    String? category,
    DateTime? createdAt,
    bool? isFavorite,
  }) {
    return Quote(
      id: id ?? this.id,
      content: content ?? this.content,
      author: author ?? this.author,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
