import 'package:equatable/equatable.dart';
import '../../domain/entities/vehicle.dart';

abstract class RentalState extends Equatable {
  const RentalState();

  @override
  List<Object?> get props => [];
}

class RentalInitial extends RentalState {}

class RentalLoading extends RentalState {}

class RentalVehiclesLoaded extends RentalState {
  final List<Vehicle> vehicles;

  const RentalVehiclesLoaded(this.vehicles);

  @override
  List<Object?> get props => [vehicles];
}

class RentalSuccess extends RentalState {
  final String bookingId;

  const RentalSuccess(this.bookingId);

  @override
  List<Object?> get props => [bookingId];
}

class RentalError extends RentalState {
  final String message;

  const RentalError(this.message);

  @override
  List<Object?> get props => [message];
}
