import 'package:flutter/material.dart';

class UserAdvicesScreen extends StatelessWidget {
  final VoidCallback onReset;
  const UserAdvicesScreen({
    required this.onReset,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Advices for single mothers"),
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