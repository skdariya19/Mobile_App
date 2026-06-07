class CueCard {
  final String id;
  final String title;
  final String summary;
  final String sourceUrl;
  final String type;
  final String category;
  final String imageUrl;

  CueCard({
    required this.id,
    required this.title,
    required this.summary,
    required this.sourceUrl,
    required this.type,
    required this.category,
    required this.imageUrl,
  });

  factory CueCard.fromJson(Map<String, dynamic> json) {
    return CueCard(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? 'Unknown',
      summary: json['summary'] ?? '',
      sourceUrl: json['source_url'] ?? '',
      type: json['type'] ?? 'generic',
      category: json['category'] ?? 'Uncategorized',
      imageUrl: json['image_url'] ?? 'https://via.placeholder.com/400',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'summary': summary,
      'source_url': sourceUrl,
      'type': type,
      'category': category,
      'image_url': imageUrl,
    };
  }
}
