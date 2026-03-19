import 'package:flutter/foundation.dart';
import 'package:single_mothers/models/registration_data.dart';

class RegistrationManager extends ChangeNotifier {
  String _firstName = '';
  String _furtherNames = '';
  String _age = '';
  String _location = '';
  String _phone = '';
  String _pin = '';

  String get firstName => _firstName;
  String get furtherNames => _furtherNames;
  String get age => _age;
  String get location => _location;
  String get phone => _phone;
  String get pin => _pin;

  RegistrationData get data {
  return RegistrationData(
    firstName: _firstName,
    furtherNames: _furtherNames,
    age: _age,
    location: _location,
    phone: _phone,
    pin: _pin,
    firstNameError: firstNameError,
    furtherNamesError: furtherNamesError,
    ageError: ageError,
    locationError: locationError,
    phoneError: phoneError,
    pinError: pinError,
    isSubmitEnabled: isValid,
  );
}

  void setFirstName(String value) {
    _firstName = value;
    notifyListeners();
  }

  void setFurtherNames(String value) {
    _furtherNames = value;
    notifyListeners();
  }

  void setAge(String value) {
    _age = value.replaceAll(RegExp(r'\D'), '');
    notifyListeners();
  }

  void setLocation(String value) {
    _location = value;
    notifyListeners();
  }

  void setPhone(String value) {
    _phone = value.replaceAll(RegExp(r'\D'), '');
    notifyListeners();
  }

  void setPin(String value) {
    _pin = value.replaceAll(RegExp(r'\D'), '');
    notifyListeners();
  }

  String? get firstNameError {
    if (_firstName.trim().isEmpty) return 'Required';
    return null;
  }

  String? get furtherNamesError {
    if (_furtherNames.trim().isEmpty) return 'Required';
    return null;
  }

  String? get ageError {
    if (_age.isEmpty) return 'Required';
    final parsed = int.tryParse(_age);
    if (parsed == null) return 'Invalid age';
    if (parsed < 12) return 'Minimum age is 12';
    return null;
  }

  String? get locationError {
    if (_location.trim().isEmpty) return 'Required';
    return null;
  }

  String? get phoneError {
    if (_phone.isEmpty) return 'Required';
    if (!RegExp(r'^0\d{9}$').hasMatch(_phone)) {
      return 'Use 10 digits starting with 0';
    }
    return null;
  }

  String? get pinError {
    if (_pin.isEmpty) return 'Required';
    if (!RegExp(r'^\d{6}$').hasMatch(_pin)) {
      return 'Use 6 digits';
    }
    return null;
  }

  bool get isValid {
    return firstNameError == null &&
        furtherNamesError == null &&
        ageError == null &&
        locationError == null &&
        phoneError == null &&
        pinError == null;
  }
}