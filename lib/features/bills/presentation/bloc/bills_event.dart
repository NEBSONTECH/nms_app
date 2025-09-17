import 'package:equatable/equatable.dart';
import '../../domain/entities/bill.dart';

abstract class BillsEvent extends Equatable {
  const BillsEvent();

  @override
  List<Object?> get props => [];
}

class SearchBills extends BillsEvent {
  final String provider;
  final String clientNumber;

  const SearchBills(this.provider, this.clientNumber);

  @override
  List<Object?> get props => [provider, clientNumber];
}

class PayBill extends BillsEvent {
  final String billId;
  final String pin;

  const PayBill(this.billId, this.pin);

  @override
  List<Object?> get props => [billId, pin];
}
