import '../entities/wallet.dart';
import '../repositories/wallet_repository.dart';

class RechargeWalletUseCase {
  final WalletRepository repository;

  RechargeWalletUseCase(this.repository);

  Future<Wallet> call(double amount) {
    return repository.recharge(amount);
  }
}
