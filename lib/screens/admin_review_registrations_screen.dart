import 'package:flutter/material.dart';
import 'package:single_mothers/models/user_model.dart';
import 'package:single_mothers/models/review_decision.dart';
import 'package:single_mothers/widgets/buttons.dart';
import 'package:single_mothers/widgets/usercard.dart';

class AdminReviewRegistrationsScreen extends StatelessWidget {
  final VoidCallback onHome;
  final VoidCallback onLogout;
  final List<UserModel> users;
  final ReviewDecision Function(int userId) getDecision;
  final void Function(int userId, ReviewDecision decision) onDecisionChanged;
  final VoidCallback onSubmit;
  final bool isLoading;
  final bool isSubmitting;

  const AdminReviewRegistrationsScreen({
    required this.users,
    required this.getDecision,
    required this.onDecisionChanged,
    required this.onSubmit,
    required this.isLoading,
    required this.isSubmitting,
    required this.onHome,
    required this.onLogout,
    super.key,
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
        appBar: AppBar(
          title: const Text('Review registrations'),
          actions: [
          HomeButton(onPressed: onHome),
          LogoutButton(onPressed: onLogout),
          ],
        ),
        body: SafeArea(
          child: SizedBox.expand(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
                      children: [
                        Expanded(
                          child: users.isEmpty
                              ? const Center(
                                  child: Text('No pending registrations.'),
                                )
                              : SingleChildScrollView(
                                  child: Column(
                                    children: users.map((user) {
                                      return Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 12),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: UserCard(
                                                firstName: user.firstName,
                                                furtherNames: user.furtherNames,
                                                phoneNumber: user.phoneNumber,
                                                location: '',
                                                age: user.age,
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            DecisionControl(
                                              selected: getDecision(user.id),
                                              onChanged: (decision) {
                                                onDecisionChanged(
                                                  user.id,
                                                  decision,
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                        ),
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerRight,
                          child: PrimaryActionButton(
                            text: isSubmitting ? 'Submitting...' : 'Submit',
                            onPressed: isSubmitting ? null : onSubmit,
                            fontSize: 24,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class DecisionControl extends StatelessWidget {
  final ReviewDecision selected;
  final ValueChanged<ReviewDecision> onChanged;

  const DecisionControl({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final approved = selected == ReviewDecision.active;

    return Column(
      children: [
        Text(
          approved ? 'Approve' : 'Reject',
          style: TextStyle(
            color: approved ? Colors.teal : Colors.red,
            fontWeight: FontWeight.w600,
          ),
        ),
        Switch(
          value: approved,
          activeThumbColor: Colors.teal,
          activeTrackColor: Colors.tealAccent,
          inactiveThumbColor: Colors.red,
          inactiveTrackColor: Colors.redAccent,
          onChanged: (value) {
            onChanged(value ? ReviewDecision.active : ReviewDecision.rejected);
          },
        ),
      ],
    );
  }
}