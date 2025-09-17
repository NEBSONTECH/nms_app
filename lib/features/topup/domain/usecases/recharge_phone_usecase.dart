import '../repositories/topup_repository.dart';

class RechargePhoneUseCase {
  final TopUpRepository repository;

  RechargePhoneUseCase(this.repository);

  Future<bool> call(String phoneNumber, String offerId, String pin) {
    return repository.rechargePhone(phoneNumber, offerId, pin);
  }
}
