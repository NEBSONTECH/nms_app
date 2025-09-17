import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/search_bills_usecase.dart';
import '../../domain/usecases/pay_bill_usecase.dart';
import 'bills_event.dart';
import 'bills_state.dart';

class BillsBloc extends Bloc<BillsEvent, BillsState> {
  final SearchBillsUseCase searchBillsUseCase;
  final PayBillUseCase payBillUseCase;

  BillsBloc(this.searchBillsUseCase, this.payBillUseCase)
      : super(BillsInitial()) {
    on<SearchBills>(_onSearchBills);
    on<PayBill>(_onPayBill);
  }

  Future<void> _onSearchBills(
    SearchBills event,
    Emitter<BillsState> emit,
  ) async {
    emit(BillsLoading());
    try {
      final bills = await searchBillsUseCase(event.provider, event.clientNumber);
      emit(BillsLoaded(bills));
    } catch (e) {
      emit(BillsError(e.toString()));
    }
  }

  Future<void> _onPayBill(
    PayBill event,
    Emitter<BillsState> emit,
  ) async {
    emit(BillsLoading());
    try {
      final success = await payBillUseCase(event.billId, event.pin);
      if (success) {
        final transactionId = 'TRX${DateTime.now().millisecondsSinceEpoch}';
        emit(BillPaymentSuccess(transactionId));
      } else {
        emit(const BillsError('PIN incorrect'));
      }
    } catch (e) {
      emit(BillsError(e.toString()));
    }
  }
}
