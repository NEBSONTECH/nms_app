import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<User?> call(String phoneNumber, String pin) {
    return repository.login(phoneNumber, pin);
  }
}
