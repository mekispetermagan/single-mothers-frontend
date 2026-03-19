import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  final String? name;

  const WelcomeScreen({
    required this.name,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // final ColorScheme cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Text(
            "Kurikayo, ${name ?? "user"}!",
            style: TextStyle(
              fontSize: 30,
            ),
          ),
        ),
      ),
    );
  }
}