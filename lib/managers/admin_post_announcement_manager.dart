import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:single_mothers/config/api_config.dart';

class AdminPostAnnouncementManager extends ChangeNotifier {
  String _title = '';
  String _body = '';
  bool _anonymous = false;
  String? _message;
  Uint8List? _imageBytes;
  String? _imageFilename;

  String get title => _title;
  String get body => _body;
  bool get anonymous => _anonymous;
  String? get message => _message;
  Uint8List? get imageBytes => _imageBytes;
  String? get imageFilename => _imageFilename;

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

  void setImage({
    required Uint8List bytes,
    required String filename,
  }) {
    _imageBytes = bytes;
    _imageFilename = filename;
    notifyListeners();
  }

  void clearImage() {
    _imageBytes = null;
    _imageFilename = null;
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
    _imageBytes = null;
    _imageFilename = null;
    notifyListeners();
  }

  Future<void> submitAnnouncement({
    required String token,
    required Future<void> Function() onUnauthorized,
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/admin/postannouncement');

    _message = null;
    notifyListeners();

    final request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = 'Bearer $token'
      ..fields['title'] = _title
      ..fields['body'] = _body
      ..fields['anonymous'] = _anonymous.toString();

    if (_imageBytes != null && _imageFilename != null) {
      request.files.add(
        http.MultipartFile.fromBytes(
          'image',
          _imageBytes!,
          filename: _imageFilename!,
        ),
      );
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    switch (response.statusCode) {
      case 200:
        _title = '';
        _body = '';
        _anonymous = false;
        _imageBytes = null;
        _imageFilename = null;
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
        print(response.body);
        _message = 'Unexpected server response.';
        notifyListeners();
        return;
    }
  }
}