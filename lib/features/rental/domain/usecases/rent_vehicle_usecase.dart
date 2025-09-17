import '../repositories/rental_repository.dart';

class RentVehicleUseCase {
  final RentalRepository repository;

  RentVehicleUseCase(this.repository);

  Future<bool> call(String vehicleId, DateTime startDate, DateTime endDate, String pin) {
    return repository.rentVehicle(vehicleId, startDate, endDate, pin);
  }
}
