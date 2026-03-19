import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final String firstName;
  final String furtherNames;
  final String phoneNumber;
  final String location;
  final int age;

  const UserCard({
    super.key,
    required this.firstName,
    required this.furtherNames,
    required this.phoneNumber,
    required this.location,
    required this.age,
  });

  String get fullName {
    return [firstName, furtherNames].where((s) => s.trim().isNotEmpty).join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        title: Text(fullName),
        subtitle: Text(phoneNumber),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('First name: $firstName'),
          Text('Further names: $furtherNames'),
          Text('Phone number: $phoneNumber'),
          Text('Location: $location'),
          Text('Age: $age'),
        ],
      ),
    );
  }
}