class AnnouncementData {
  final int id;
  final String title;
  final String body;
  final String author;
  final DateTime createdAt;

  const AnnouncementData({
    required this.id,
    required this.title,
    required this.body,
    required this.author,
    required this.createdAt,
  });
}