import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_balance_usecase.dart';
import '../../domain/usecases/recharge_wallet_usecase.dart';
import 'wallet_event.dart';
import 'wallet_state.dart';

class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final GetBalanceUseCase getBalanceUseCase;
  final RechargeWalletUseCase rechargeWalletUseCase;

  WalletBloc(this.getBalanceUseCase, this.rechargeWalletUseCase)
      : super(WalletInitial()) {
    on<LoadBalance>(_onLoadBalance);
    on<RechargeWallet>(_onRechargeWallet);
  }

  Future<void> _onLoadBalance(
    LoadBalance event,
    Emitter<WalletState> emit,
  ) async {
    emit(WalletLoading());
    try {
      final wallet = await getBalanceUseCase();
      emit(WalletLoaded(wallet));
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }

  Future<void> _onRechargeWallet(
    RechargeWallet event,
    Emitter<WalletState> emit,
  ) async {
    emit(WalletLoading());
    try {
      final wallet = await rechargeWalletUseCase(event.amount);
      emit(WalletLoaded(wallet));
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }
}
