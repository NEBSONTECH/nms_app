import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthEvent {
  final String phoneNumber;
  final String pin;

  const LoginRequested(this.phoneNumber, this.pin);

  @override
  List<Object?> get props => [phoneNumber, pin];
}

class LogoutRequested extends AuthEvent {}

class CheckAuthStatus extends AuthEvent {}
