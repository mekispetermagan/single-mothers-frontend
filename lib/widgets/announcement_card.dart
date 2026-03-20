import 'package:flutter/material.dart';
import 'package:single_mothers/models/announcement.dart';

class AnnouncementCard extends StatelessWidget {
  final AnnouncementData announcement;

  const AnnouncementCard({
    required this.announcement,
    super.key,
  });

  String get formattedDate {
    final date = announcement.createdAt;
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$day/$month/$year';
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = announcement.imageUrl;

    return Card(
      child: ExpansionTile(
        title: Text(announcement.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('By ${announcement.author}'),
            Text(formattedDate),
          ],
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (imageUrl != null) ...[
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 240,
                maxHeight: 240,
              ),
              child: Image.network(
                imageUrl,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 12),
          ],
          Text(announcement.body),
        ],
      ),
    );
  }
}