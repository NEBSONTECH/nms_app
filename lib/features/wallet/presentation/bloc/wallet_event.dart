import 'package:equatable/equatable.dart';

abstract class WalletEvent extends Equatable {
  const WalletEvent();

  @override
  List<Object?> get props => [];
}

class LoadBalance extends WalletEvent {}

class RechargeWallet extends WalletEvent {
  final double amount;

  const RechargeWallet(this.amount);

  @override
  List<Object?> get props => [amount];
}
