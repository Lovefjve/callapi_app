class Book {
  final String title;
  final List<String> authors;
  final int? coverId;
  final int? firstPublishYear;
  final String key;

  Book({
    required this.title,
    required this.authors,
    required this.key,
    this.coverId,
    this.firstPublishYear,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] as String? ?? 'No title',
      authors: (json['author_name'] as List<dynamic>?)?.cast<String>() ?? ['Unknown'],
      key: json['key'] as String? ?? '',
      coverId: (json['cover_i'] is int) ? json['cover_i'] as int : null,
      firstPublishYear: json['first_publish_year'] is int ? json['first_publish_year'] as int : null,
    );
  }
}
