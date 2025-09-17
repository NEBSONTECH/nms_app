import '../../domain/entities/vehicle.dart';

class RentalLocalDataSource {
  final List<Vehicle> _vehicles = const [
    Vehicle(
      id: 'V001',
      name: 'Toyota Corolla 2020',
      type: 'Économique',
      pricePerDay: 15000,
      location: 'Ouagadougou Centre',
    ),
    Vehicle(
      id: 'V002',
      name: 'Nissan Patrol 2019',
      type: '4x4',
      pricePerDay: 35000,
      location: 'Ouagadougou Sud',
    ),
    Vehicle(
      id: 'V003',
      name: 'Honda CBR 250 2021',
      type: 'Moto',
      pricePerDay: 8000,
      location: 'Gounghin',
    ),
    Vehicle(
      id: 'V004',
      name: 'Mercedes C-Class 2022',
      type: 'Luxe',
      pricePerDay: 75000,
      location: 'Zone du Bois',
    ),
    Vehicle(
      id: 'V005',
      name: 'Ford Transit 2020',
      type: 'Utilitaire',
      pricePerDay: 25000,
      location: 'Secteur 15',
    ),
  ];

  Future<List<Vehicle>> getVehicles(String? type) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (type == null || type.isEmpty) {
      return _vehicles;
    }
    
    return _vehicles.where((v) => v.type == type).toList();
  }

  Future<bool> rentVehicle(String vehicleId, DateTime startDate, DateTime endDate, String pin) async {
    await Future.delayed(const Duration(seconds: 2));
    return pin == '1234';
  }
}
