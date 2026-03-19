import 'package:flutter/material.dart';
import 'package:single_mothers/widgets/buttons.dart';

class AdminMenuScreen extends StatelessWidget {
  final VoidCallback onReviewRegistrations;
  final VoidCallback onManageUsers;
  final VoidCallback onPostAnnouncement;
  final VoidCallback onReviewStories;
  final VoidCallback onEvaluateSurveys;
  final VoidCallback onViewReports;

  const AdminMenuScreen({
    required this.onReviewRegistrations,
    required this.onManageUsers,
    required this.onPostAnnouncement,
    required this.onReviewStories,
    required this.onEvaluateSurveys,
    required this.onViewReports,
    super.key
    });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Theme.of(context).brightness,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: Text("Admin menu")),
        body: SafeArea(
          child: SizedBox.expand(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 48,
                vertical: 12,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PrimaryActionButton(
                    text: "Review registrations",
                    onPressed: onReviewRegistrations,
                    fontSize: 21,
                  ),
                  PrimaryActionButton(
                    text: "Manage users",
                    onPressed: onManageUsers,
                    fontSize: 21,
                  ),
                  PrimaryActionButton(
                    text: "Post an announcement",
                    onPressed: onPostAnnouncement,
                    fontSize: 21,
                  ),
                  PrimaryActionButton(
                    text: "Review stories",
                    onPressed: onReviewStories,
                    fontSize: 21,
                  ),
                  PrimaryActionButton(
                    text: "Evaluate surveys",
                    onPressed: onEvaluateSurveys,
                    fontSize: 21,
                  ),
                  PrimaryActionButton(
                    text: "View reports",
                    onPressed: onViewReports,
                    fontSize: 21,
                  ),
                ],
              )
            ),
          ),
          ),
      ),
    );
  }
}