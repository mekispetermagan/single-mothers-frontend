import 'package:flutter/material.dart';

class UserGetSupportScreen extends StatelessWidget {
  final VoidCallback onReset;
  const UserGetSupportScreen({
    required this.onReset,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Get support"),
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