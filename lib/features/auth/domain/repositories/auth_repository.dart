import '../entities/user.dart';

abstract class AuthRepository {
  Future<User?> login(String phoneNumber, String pin);
  Future<void> logout();
  Future<User?> getCurrentUser();
}
