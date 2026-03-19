class UserModel {
  final int id;
  final String firstName;
  final String furtherNames;
  final String phoneNumber;
  final int age;

  const UserModel({
    required this.id,
    required this.firstName,
    required this.furtherNames,
    required this.phoneNumber,
    required this.age,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      firstName: json['first_name'] as String,
      furtherNames: json['further_names'] as String,
      phoneNumber: json['phone_number'] as String,
      age: json['age'] as int,
    );
  }
}