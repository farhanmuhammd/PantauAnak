class JournalModel {
  final String id;
  final String title;
  final String caption;
  final String image;
  final DateTime createdAt;

  JournalModel({
    required this.id,
    required this.title,
    required this.caption,
    required this.image,
    required this.createdAt,
  });

  String get imageUrl {
    return 'http://localhost:3000/${image.replaceAll("\\", "/")}';
  }

  factory JournalModel.fromJson(Map<String, dynamic> json) {
    return JournalModel(
      id: json['_id'] ?? '',
      title: json['title'] ?? '',
      caption: json['caption'] ?? '',
      image: json['image'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
