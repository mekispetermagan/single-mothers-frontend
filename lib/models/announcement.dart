class AnnouncementData {
  final int id;
  final String title;
  final String body;
  final String author;
  final DateTime createdAt;
  final String? imageUrl;

  const AnnouncementData({
    required this.id,
    required this.title,
    required this.body,
    required this.author,
    required this.createdAt,
    required this.imageUrl,
  });
}