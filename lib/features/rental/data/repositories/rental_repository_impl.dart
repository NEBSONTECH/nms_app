import '../../domain/entities/vehicle.dart';
import '../../domain/repositories/rental_repository.dart';
import '../datasources/rental_local_datasource.dart';

class RentalRepositoryImpl implements RentalRepository {
  final RentalLocalDataSource localDataSource;

  RentalRepositoryImpl(this.localDataSource);

  @override
  Future<List<Vehicle>> getVehicles(String? type) {
    return localDataSource.getVehicles(type);
  }

  @override
  Future<bool> rentVehicle(String vehicleId, DateTime startDate, DateTime endDate, String pin) {
    return localDataSource.rentVehicle(vehicleId, startDate, endDate, pin);
  }
}
