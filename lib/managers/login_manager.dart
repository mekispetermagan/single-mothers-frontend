import 'package:flutter/foundation.dart';

class LoginManager extends ChangeNotifier {
  String _phone = '';
  String _pin = '';

  String get phone => _phone;
  String get pin => _pin;

  bool get numberIsValid =>
    RegExp(r'^0[0-9]{9}$').hasMatch(_phone);

  bool get canSubmit => numberIsValid && _pin.length == 6;

  void setPhone(String value) {
    _phone = value.replaceAll(RegExp(r'[^0-9]'), '');
    notifyListeners();
  }

  void setPin(String value) {
    _pin = value;
    notifyListeners();
  }
}