import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_vehicles_usecase.dart';
import '../../domain/usecases/rent_vehicle_usecase.dart';
import 'rental_event.dart';
import 'rental_state.dart';

class RentalBloc extends Bloc<RentalEvent, RentalState> {
  final GetVehiclesUseCase getVehiclesUseCase;
  final RentVehicleUseCase rentVehicleUseCase;

  RentalBloc(this.getVehiclesUseCase, this.rentVehicleUseCase)
      : super(RentalInitial()) {
    on<LoadVehicles>(_onLoadVehicles);
    on<RentVehicle>(_onRentVehicle);
  }

  Future<void> _onLoadVehicles(
    LoadVehicles event,
    Emitter<RentalState> emit,
  ) async {
    emit(RentalLoading());
    try {
      final vehicles = await getVehiclesUseCase(event.type);
      emit(RentalVehiclesLoaded(vehicles));
    } catch (e) {
      emit(RentalError(e.toString()));
    }
  }

  Future<void> _onRentVehicle(
    RentVehicle event,
    Emitter<RentalState> emit,
  ) async {
    emit(RentalLoading());
    try {
      final success = await rentVehicleUseCase(
        event.vehicleId,
        event.startDate,
        event.endDate,
        event.pin,
      );
      if (success) {
        final bookingId = 'RENT${DateTime.now().millisecondsSinceEpoch}';
        emit(RentalSuccess(bookingId));
      } else {
        emit(const RentalError('PIN incorrect'));
      }
    } catch (e) {
      emit(RentalError(e.toString()));
    }
  }
}
