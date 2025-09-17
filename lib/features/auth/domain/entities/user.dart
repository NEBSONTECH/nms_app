import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String phoneNumber;
  final String name;
  final String pin;

  const User({
    required this.phoneNumber,
    required this.name,
    required this.pin,
  });

  @override
  List<Object?> get props => [phoneNumber, name, pin];
}
