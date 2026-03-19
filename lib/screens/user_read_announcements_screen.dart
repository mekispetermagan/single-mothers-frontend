import 'package:flutter/material.dart';
import 'package:single_mothers/models/announcement.dart';
import 'package:single_mothers/widgets/announcement_card.dart';
import 'package:single_mothers/widgets/buttons.dart';

class UserReadAnnouncementsScreen extends StatelessWidget {
  final List<AnnouncementData> announcements;
  final VoidCallback onHome;
  final VoidCallback onLogout;
  final String? message;
  final VoidCallback clearMessage;

  const UserReadAnnouncementsScreen({
    required this.announcements,
    required this.onHome,
    required this.onLogout,
    required this.message,
    required this.clearMessage,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        if (message != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message!)),
            );
            clearMessage();
          });
        }
        return Scaffold(
          appBar: AppBar(
            title: const Text('Recent Announcements'),
            actions: [
              HomeButton(onPressed: onHome),
              LogoutButton(onPressed: onLogout),
            ],
          ),
          body: SafeArea(
            child: SizedBox.expand(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: announcements.isEmpty
                              ? const Center(
                                  child: Padding(
                                    padding: EdgeInsets.only(top: 48),
                                    child: Text('No announcements yet.'),
                                  ),
                                )
                              : Column(
                                  children: announcements.map((announcement) {
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 12),
                                      child: AnnouncementCard(
                                        announcement: announcement,
                                      ),
                                    );
                                  }).toList(),
                                ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.icon(
                        onPressed: onHome,
                        icon: const Icon(Icons.home),
                        label: const Text('Home'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }
}