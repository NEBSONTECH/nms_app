import 'package:equatable/equatable.dart';
import '../../domain/entities/topup_offer.dart';

abstract class TopUpState extends Equatable {
  const TopUpState();

  @override
  List<Object?> get props => [];
}

class TopUpInitial extends TopUpState {}

class TopUpLoading extends TopUpState {}

class TopUpOffersLoaded extends TopUpState {
  final List<TopUpOffer> offers;

  const TopUpOffersLoaded(this.offers);

  @override
  List<Object?> get props => [offers];
}

class TopUpSuccess extends TopUpState {
  final String transactionId;

  const TopUpSuccess(this.transactionId);

  @override
  List<Object?> get props => [transactionId];
}

class TopUpError extends TopUpState {
  final String message;

  const TopUpError(this.message);

  @override
  List<Object?> get props => [message];
}
