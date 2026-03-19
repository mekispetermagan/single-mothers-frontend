import 'package:flutter/material.dart';

class UserGameScreen extends StatelessWidget {
  final VoidCallback onReset;
  const UserGameScreen({
    required this.onReset,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Game"),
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