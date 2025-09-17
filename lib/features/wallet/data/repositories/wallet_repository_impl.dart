import '../../domain/entities/wallet.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../datasources/wallet_local_datasource.dart';

class WalletRepositoryImpl implements WalletRepository {
  final WalletLocalDataSource localDataSource;

  WalletRepositoryImpl(this.localDataSource);

  @override
  Future<Wallet> getBalance() {
    return localDataSource.getBalance();
  }

  @override
  Future<Wallet> recharge(double amount) {
    return localDataSource.recharge(amount);
  }
}
