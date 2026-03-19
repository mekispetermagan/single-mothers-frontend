class RegistrationData {
  final String firstName;
  final String furtherNames;
  final String age;
  final String location;
  final String phone;
  final String pin;

  final String? firstNameError;
  final String? furtherNamesError;
  final String? ageError;
  final String? locationError;
  final String? phoneError;
  final String? pinError;

  final bool isSubmitEnabled;

  const RegistrationData({
    required this.firstName,
    required this.furtherNames,
    required this.age,
    required this.location,
    required this.phone,
    required this.pin,
    required this.firstNameError,
    required this.furtherNamesError,
    required this.ageError,
    required this.locationError,
    required this.phoneError,
    required this.pinError,
    required this.isSubmitEnabled,
  });
}
