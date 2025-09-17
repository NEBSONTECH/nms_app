import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.phoneNumber,
    required super.name,
    required super.pin,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      phoneNumber: json['phoneNumber'],
      name: json['name'],
      pin: json['pin'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phoneNumber': phoneNumber,
      'name': name,
      'pin': pin,
    };
  }
}
