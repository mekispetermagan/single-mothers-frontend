import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:single_mothers/models/user_model.dart';
import 'package:single_mothers/models/review_decision.dart';
import 'package:single_mothers/config/api_config.dart';

class AdminReviewRegistrationsManager extends ChangeNotifier {

  final List<UserModel> _users = [];
  final Map<int, ReviewDecision> _decisions = {};

  bool _isLoading = false;
  bool _isSubmitting = false;
  String? _errorMessage;
  String? _successMessage;

  List<UserModel> get users => List.unmodifiable(_users);
  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;

  ReviewDecision decisionFor(int userId) {
    return _decisions[userId] ?? ReviewDecision.active;
  }

  void setDecision(int userId, ReviewDecision decision) {
    _decisions[userId] = decision;
    notifyListeners();
  }

  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  Future<void> loadPendingUsers({
    required String token,
    required Future<void> Function() onUnauthorized,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/admin/pending'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 401) {
        await onUnauthorized();
        _errorMessage = 'Session expired.';
        _isLoading = false;
        notifyListeners();
        return;
      }

      if (response.statusCode != 200) {
        _errorMessage = 'Failed to load pending users.';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final data = jsonDecode(response.body) as List<dynamic>;
      final loadedUsers = data
          .map((item) => UserModel.fromJson(item as Map<String, dynamic>))
          .toList();

      _users
        ..clear()
        ..addAll(loadedUsers);

      _decisions
        ..clear()
        ..addEntries(_users.map((user) => MapEntry(user.id, ReviewDecision.active)));
    } catch (e) {
      _errorMessage = 'Failed to load pending users.';
      print('loadPendingUsers error: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> submitReviews({
    required String token,
    required Future<void> Function() onUnauthorized,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      final payload = _users
          .map(
            (user) => {
              'id': user.id,
              'status': decisionFor(user.id).name,
            },
          )
          .toList();

      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/admin/review'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(payload),
      );

      if (response.statusCode == 401) {
        await onUnauthorized();
        _errorMessage = 'Session expired.';
        _isSubmitting = false;
        notifyListeners();
        return;
      }

      if (response.statusCode != 200) {
        _errorMessage = 'Failed to submit reviews.';
        _isSubmitting = false;
        notifyListeners();
        return;
      }

      _successMessage = 'Reviews submitted successfully.';
      await loadPendingUsers(
        token: token,
        onUnauthorized: onUnauthorized,
      );
    } catch (_) {
      _errorMessage = 'Failed to submit reviews.';
    }

    _isSubmitting = false;
    notifyListeners();
  }
}