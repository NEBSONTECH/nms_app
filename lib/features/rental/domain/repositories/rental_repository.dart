import '../entities/vehicle.dart';

abstract class RentalRepository {
  Future<List<Vehicle>> getVehicles(String? type);
  Future<bool> rentVehicle(String vehicleId, DateTime startDate, DateTime endDate, String pin);
}
