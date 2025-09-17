import 'package:equatable/equatable.dart';
import '../../domain/entities/vehicle.dart';

abstract class RentalEvent extends Equatable {
  const RentalEvent();

  @override
  List<Object?> get props => [];
}

class LoadVehicles extends RentalEvent {
  final String? type;

  const LoadVehicles([this.type]);

  @override
  List<Object?> get props => [type];
}

class RentVehicle extends RentalEvent {
  final String vehicleId;
  final DateTime startDate;
  final DateTime endDate;
  final String pin;

  const RentVehicle(this.vehicleId, this.startDate, this.endDate, this.pin);

  @override
  List<Object?> get props => [vehicleId, startDate, endDate, pin];
}
