import 'package:flutter/material.dart';
import 'package:single_mothers/widgets.dart';

class UserMenuScreen extends StatelessWidget {
  final VoidCallback onAnnouncements;
  final VoidCallback onStory;
  final VoidCallback onGetSupport;
  final VoidCallback onAdvices;
  final VoidCallback onGame;

  const UserMenuScreen({
    required this.onAnnouncements,
    required this.onStory,
    required this.onGetSupport,
    required this.onAdvices,
    required this.onGame,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox.expand(
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 48,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                PrimaryActionButton(
                  text: "News",
                  onPressed: onAnnouncements,
                  fontSize: 24,
                ),
                PrimaryActionButton(
                  text: "Story of the week",
                  onPressed: onStory,
                  fontSize: 24,
                ),
                PrimaryActionButton(
                  text: "Get support",
                  onPressed: onGetSupport,
                  fontSize: 24,
                ),
                PrimaryActionButton(
                  text: "Advices",
                  onPressed: onAdvices,
                  fontSize: 24,
                ),
                PrimaryActionButton(
                  text: "Take a survey",
                  onPressed: null,
                  fontSize: 24,
                ),
                PrimaryActionButton(
                  text: "Game",
                  onPressed: onGame,
                  fontSize: 24,
                ),
              ],
            )
            ),
        ),
        )
    );
  }
}