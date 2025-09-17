import 'package:equatable/equatable.dart';
import '../../domain/entities/topup_offer.dart';

abstract class TopUpEvent extends Equatable {
  const TopUpEvent();

  @override
  List<Object?> get props => [];
}

class LoadOffers extends TopUpEvent {
  final String operator;

  const LoadOffers(this.operator);

  @override
  List<Object?> get props => [operator];
}

class RechargePhone extends TopUpEvent {
  final String phoneNumber;
  final String offerId;
  final String pin;

  const RechargePhone(this.phoneNumber, this.offerId, this.pin);

  @override
  List<Object?> get props => [phoneNumber, offerId, pin];
}
