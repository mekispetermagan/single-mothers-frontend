import 'package:flutter/material.dart';

class PendingApprovalScreen extends StatelessWidget {
  final String? name;
  const PendingApprovalScreen({
    required this.name,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Center(
            child: Text(
              "Your account is pending, ${name ?? "user"}. \nCheck back later.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
              ),
            ),
        ),
      ),
    );
  }
}