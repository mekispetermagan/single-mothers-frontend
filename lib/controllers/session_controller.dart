import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:single_mothers/config/api_config.dart';
import 'package:single_mothers/models/registration_data.dart';

enum SessionStatus {
  loggedOut,
  restoring,
  loggingIn,
  registering,
  pendingApproval,
  welcome,
  user,
  admin,
}

class SessionController extends ChangeNotifier {
  SessionStatus _status = SessionStatus.restoring;

  final _secureStorage = const FlutterSecureStorage();

  String? _accessToken;
  String _name = '';
  String? _registrationMessage;
  String? _loginMessage;

  String? get loginMessage => _loginMessage;
  String? get registrationMessage => _registrationMessage;

  SessionStatus get status => _status;
  String? get token => _accessToken;
  String get name => _name;

  bool get isLoggedIn =>
      _status == SessionStatus.user || _status == SessionStatus.admin;

  bool get isAdmin => _status == SessionStatus.admin;
  bool get isUser => _status == SessionStatus.user;

  void clearRegistrationMessage() {
    _registrationMessage = null;
    notifyListeners();
  }

  void clearLoginMessage() {
    _loginMessage = null;
    notifyListeners();
  }

  Future<void> restoreSession() async {
    _status = SessionStatus.restoring;
    notifyListeners();

    final token = await _secureStorage.read(key: 'access_token');
    if (token == null || token.isEmpty) {
      await _clearStoredSession();
      _status = SessionStatus.loggedOut;
      notifyListeners();
      return;
    }

    final uri = Uri.parse('${ApiConfig.baseUrl}/auth/me');

    try {
      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode != 200) {
        await _clearStoredSession();
        _status = SessionStatus.loggedOut;
        notifyListeners();
        return;
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      await _persistSession(data: data);
      await _setAuthenticated(data: data);
    } catch (_) {
      await _clearStoredSession();
      _status = SessionStatus.loggedOut;
      notifyListeners();
    }
  }

  void startLogin() {
    _loginMessage = null;
    _status = SessionStatus.loggingIn;
    notifyListeners();
  }

  void startRegister() {
    _registrationMessage = null;
    _status = SessionStatus.registering;
    notifyListeners();
  }

  Future<void> submitLogin(String phone, String pin) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/auth/login');

    _loginMessage = null;
    notifyListeners();

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'phone': phone,
        'pin': pin,
      }),
    );

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final status = data['status'] as String;

    switch (status) {
      case 'OK':
        await _persistSession(data: data);
        await _setAuthenticated(data: data);
        return;

      case 'PENDING_APPROVAL':
        setPendingApproval();
        return;

      case 'WRONG_PIN':
        _loginMessage = 'Wrong PIN.';
        _status = SessionStatus.loggingIn;
        notifyListeners();
        return;

      case 'LOCKED':
        final retryAfter = data['retry_after_seconds'] as int;
        _loginMessage = 'Too many attempts. Try again in $retryAfter seconds.';
        _status = SessionStatus.loggingIn;
        notifyListeners();
        return;

      case 'NO_ACCOUNT':
        _loginMessage = 'No account found for this number.';
        _status = SessionStatus.loggingIn;
        notifyListeners();
        return;

      case 'REJECTED':
        _loginMessage = 'This account was rejected.';
        _status = SessionStatus.loggingIn;
        notifyListeners();
        return;

      default:
        _loginMessage = 'Unexpected server response.';
        _status = SessionStatus.loggingIn;
        notifyListeners();
        return;
    }
  }

  Future<void> submitRegistration({
    required RegistrationData registrationData,
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/registration/register');

    _registrationMessage = null;
    notifyListeners();

    _name = registrationData.firstName;

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'first_name': registrationData.firstName,
        'further_names': registrationData.furtherNames,
        'age': registrationData.age,
        'location': registrationData.location,
        'phone_number': registrationData.phone,
        'pin': registrationData.pin,
      }),
    );

    if (response.statusCode == 200) {
      setPendingApproval();
      return;
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;

    switch (response.statusCode) {
      case 409:
        _registrationMessage = data['detail'] as String;
        _status = SessionStatus.registering;
        notifyListeners();
        return;

      case 422:
        _registrationMessage = 'Please check the form fields.';
        _status = SessionStatus.registering;
        notifyListeners();
        return;

      default:
        _registrationMessage = 'Unexpected server response.';
        _status = SessionStatus.registering;
        notifyListeners();
        return;
    }
  }

  Future<void> logout() async {
    await _clearStoredSession();
    _status = SessionStatus.loggedOut;
    notifyListeners();
  }

  void setPendingApproval() {
    _accessToken = null;
    _status = SessionStatus.pendingApproval;
    notifyListeners();
  }

  Future<void> handleUnauthorized() async {
    await logout();
  }

  Future<void> _persistSession({
    required Map<String, dynamic> data,
  }) async {
    await _secureStorage.write(
      key: 'access_token',
      value: data['access_token'] as String,
    );
    await _secureStorage.write(
      key: 'role',
      value: data['role'] as String,
    );
    await _secureStorage.write(
      key: 'name',
      value: data['name'] as String,
    );
  }

  Future<void> _setAuthenticated({
    required Map<String, dynamic> data,
  }) async {
    _accessToken = data['access_token'] as String;
    final role = data['role'] as String;
    _name = data['name'] as String;

    _status = SessionStatus.welcome;
    notifyListeners();

    await Future<void>.delayed(const Duration(seconds: 2));

    _status = role == 'admin' ? SessionStatus.admin : SessionStatus.user;
    notifyListeners();
  }

  Future<void> _clearStoredSession() async {
    _accessToken = null;
    _name = '';

    await _secureStorage.delete(key: 'access_token');
    await _secureStorage.delete(key: 'role');
    await _secureStorage.delete(key: 'name');
  }
}