class PostModel {
  final int id;
  final String slug;
  final String url;
  final String title;
  final String content;
  final String image;
  final String thumbnail;
  final String status;
  final String category;
  final DateTime publishedAt;
  final DateTime updatedAt;
  final int userId;

  PostModel({
    required this.id,
    required this.slug,
    required this.url,
    required this.title,
    required this.content,
    required this.image,
    required this.thumbnail,
    required this.status,
    required this.category,
    required this.publishedAt,
    required this.updatedAt,
    required this.userId,
  });

  // Factory constructor to create a PostModel from JSON
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] as int,
      slug: json['slug'] as String,
      url: json['url'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      image: json['image'] as String,
      thumbnail: json['thumbnail'] as String,
      status: json['status'] as String,
      category: json['category'] as String,
      publishedAt: DateTime.parse(
        _convertDateFormat(json['publishedAt'] as String),
      ),
      updatedAt: DateTime.parse(
        _convertDateFormat(json['updatedAt'] as String),
      ),
      userId: json['userId'] as int,
    );
  }

  // Method to convert a PostModel instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'slug': slug,
      'url': url,
      'title': title,
      'content': content,
      'image': image,
      'thumbnail': thumbnail,
      'status': status,
      'category': category,
      'publishedAt': _formatDate(publishedAt),
      'updatedAt': _formatDate(updatedAt),
      'userId': userId,
    };
  }

  // Helper to convert dd/MM/yyyy HH:mm:ss to yyyy-MM-ddTHH:mm:ss (ISO 8601) for DateTime.parse
  static String _convertDateFormat(String dateStr) {
    // Input format: "04/02/2023 13:25:21" (dd/MM/yyyy HH:mm:ss)
    final parts = dateStr.split(' ');
    final dateParts = parts[0].split('/');
    final timePart = parts[1];
    return '${dateParts[2]}-${dateParts[1].padLeft(2, '0')}-${dateParts[0].padLeft(2, '0')}T$timePart';
  }

  // Helper to format DateTime back to dd/MM/yyyy HH:mm:ss string
  static String _formatDate(DateTime dateTime) {
    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    final year = dateTime.year.toString();
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final second = dateTime.second.toString().padLeft(2, '0');
    return '$day/$month/$year $hour:$minute:$second';
  }
}
