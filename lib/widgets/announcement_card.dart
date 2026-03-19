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
          Text(announcement.body),
        ],
      ),
    );
  }
}