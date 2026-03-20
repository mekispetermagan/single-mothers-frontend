import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:single_mothers/config/api_config.dart';
import 'package:single_mothers/models/announcement.dart';

class UserReadAnnouncementsManager extends ChangeNotifier {
  List<AnnouncementData> _announcements = [];
  String? _message;
  bool _isLoading = false;

  List<AnnouncementData> get announcements => List.unmodifiable(_announcements);
  String? get message => _message;
  bool get isLoading => _isLoading;

  void clearMessage() {
    _message = null;
    notifyListeners();
  }

  void reset() {
    _announcements = [];
    _message = null;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadAnnouncements({
    required String token,
    required Future<void> Function() onUnauthorized
  }) async {
    _isLoading = true;
    _message = null;
    notifyListeners();

    final uri = Uri.parse('${ApiConfig.baseUrl}/user/get_announcements');

    try {
      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 401) {
        await onUnauthorized();
        _message = 'Session expired.';
        _isLoading = false;
        notifyListeners();
        return;
      }

      if (response.statusCode != 200) {
        _message = 'Failed to load announcements.';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final decoded = jsonDecode(response.body);

      if (decoded is! List) {
        _message = 'Invalid server response.';
        _isLoading = false;
        notifyListeners();
        return;
      }

      _announcements = decoded.map<AnnouncementData>((item) {
        final map = item as Map<String, dynamic>;

        return AnnouncementData(
          id: map['id'] as int,
          title: map['title'] as String,
          body: map['body'] as String,
          author: map['author_name'] as String,
          createdAt: DateTime.parse(map['created_at'] as String),
          imageUrl: map['image_url'] as String?,
        );
      }).toList();

      _message = 'Announcements loaded.';
    } catch (_) {
      _message = 'Failed to load announcements.';
    }

    _isLoading = false;
    notifyListeners();
  }
}