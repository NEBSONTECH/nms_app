import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_offers_usecase.dart';
import '../../domain/usecases/recharge_phone_usecase.dart';
import 'topup_event.dart';
import 'topup_state.dart';

class TopUpBloc extends Bloc<TopUpEvent, TopUpState> {
  final GetOffersUseCase getOffersUseCase;
  final RechargePhoneUseCase rechargePhoneUseCase;

  TopUpBloc(this.getOffersUseCase, this.rechargePhoneUseCase)
      : super(TopUpInitial()) {
    on<LoadOffers>(_onLoadOffers);
    on<RechargePhone>(_onRechargePhone);
  }

  Future<void> _onLoadOffers(
    LoadOffers event,
    Emitter<TopUpState> emit,
  ) async {
    emit(TopUpLoading());
    try {
      final offers = await getOffersUseCase(event.operator);
      emit(TopUpOffersLoaded(offers));
    } catch (e) {
      emit(TopUpError(e.toString()));
    }
  }

  Future<void> _onRechargePhone(
    RechargePhone event,
    Emitter<TopUpState> emit,
  ) async {
    emit(TopUpLoading());
    try {
      final success = await rechargePhoneUseCase(
        event.phoneNumber,
        event.offerId,
        event.pin,
      );
      if (success) {
        final transactionId = 'TOP${DateTime.now().millisecondsSinceEpoch}';
        emit(TopUpSuccess(transactionId));
      } else {
        emit(const TopUpError('PIN incorrect'));
      }
    } catch (e) {
      emit(TopUpError(e.toString()));
    }
  }
}
