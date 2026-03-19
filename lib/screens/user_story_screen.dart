import 'package:flutter/material.dart';

class UserStoryScreen extends StatelessWidget {
  final VoidCallback onReset;
  const UserStoryScreen({
    required this.onReset,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Story of the week"),
        actions: <Widget>[
          IconButton(
          icon: const Icon(Icons.home, size: 36),
          onPressed: onReset,
        )
        ],
      ),
      body: Center(
        child: Text('Coming soon...'),
      ),
    );
  }
}