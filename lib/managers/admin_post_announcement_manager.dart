import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:single_mothers/config/api_config.dart';

class AdminPostAnnouncementManager extends ChangeNotifier {
  String _title = '';
  String _body = '';
  bool _anonymous = false;
  String? _message;

  String get title => _title;
  String get body => _body;
  bool get anonymous => _anonymous;
  String? get message => _message;

  void setTitle(String value) {
    _title = value;
    notifyListeners();
  }

  void setBody(String value) {
    _body = value;
    notifyListeners();
  }

  void setAnonymous(bool value) {
    _anonymous = value;
    notifyListeners();
  }

  String? get titleError {
    if (_title.trim().isEmpty) return 'Required';
    if (_title.trim().length > 200) return 'Maximum 200 characters';
    return null;
  }

  String? get bodyError {
    if (_body.trim().isEmpty) return 'Required';
    if (_body.trim().length > 5000) return 'Maximum 5000 characters';
    return null;
  }

  bool get isSubmitEnabled {
    return titleError == null && bodyError == null;
  }

  void clearMessage() {
    _message = null;
    notifyListeners();
  }

  void reset() {
    _title = '';
    _body = '';
    _anonymous = false;
    _message = null;
    notifyListeners();
  }

  Future<void> submitAnnouncement({
    required String token,
    required Future<void> Function() onUnauthorized,
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/admin/postannouncement');

    _message = null;
    notifyListeners();

    final response = await http.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'title': _title,
        'body': _body,
        'anonymous': _anonymous,
      }),
    );

    switch (response.statusCode) {
      case 200:
        _title = '';
        _body = '';
        _message = 'Announcement posted.';
        notifyListeners();
        return;

      case 401:
        await onUnauthorized();
        _message = 'Session expired.';
        notifyListeners();
        return;

      case 422:
        print(response.body);
        _message = 'Please check the form fields.';
        notifyListeners();
        return;

      default:
        _message = 'Unexpected server response.';
        notifyListeners();
        return;
    }
  }
}