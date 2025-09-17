import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/wallet.dart';

class WalletLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String balanceKey = 'wallet_balance';
  static const double initialBalance = 75000.0;

  WalletLocalDataSource(this.sharedPreferences);

  Future<Wallet> getBalance() async {
    final balance = sharedPreferences.getDouble(balanceKey) ?? initialBalance;
    return Wallet(balance: balance);
  }

  Future<Wallet> recharge(double amount) async {
    final currentBalance = sharedPreferences.getDouble(balanceKey) ?? initialBalance;
    final newBalance = currentBalance + amount;
    await sharedPreferences.setDouble(balanceKey, newBalance);
    return Wallet(balance: newBalance);
  }

  Future<Wallet> debit(double amount) async {
    final currentBalance = sharedPreferences.getDouble(balanceKey) ?? initialBalance;
    final newBalance = currentBalance - amount;
    await sharedPreferences.setDouble(balanceKey, newBalance);
    return Wallet(balance: newBalance);
  }
}
