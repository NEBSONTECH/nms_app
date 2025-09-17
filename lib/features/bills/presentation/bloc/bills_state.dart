import 'package:equatable/equatable.dart';
import '../../domain/entities/bill.dart';

abstract class BillsState extends Equatable {
  const BillsState();

  @override
  List<Object?> get props => [];
}

class BillsInitial extends BillsState {}

class BillsLoading extends BillsState {}

class BillsLoaded extends BillsState {
  final List<Bill> bills;

  const BillsLoaded(this.bills);

  @override
  List<Object?> get props => [bills];
}

class BillPaymentSuccess extends BillsState {
  final String transactionId;

  const BillPaymentSuccess(this.transactionId);

  @override
  List<Object?> get props => [transactionId];
}

class BillsError extends BillsState {
  final String message;

  const BillsError(this.message);

  @override
  List<Object?> get props => [message];
}
