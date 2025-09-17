import '../entities/wallet.dart';

abstract class WalletRepository {
  Future<Wallet> getBalance();
  Future<Wallet> recharge(double amount);
}
