import '../entities/vehicle.dart';
import '../repositories/rental_repository.dart';

class GetVehiclesUseCase {
  final RentalRepository repository;

  GetVehiclesUseCase(this.repository);

  Future<List<Vehicle>> call(String? type) {
    return repository.getVehicles(type);
  }
}
