import 'package:equatable/equatable.dart';

class Vehicle extends Equatable {
  final String id;
  final String name;
  final String type;
  final double pricePerDay;
  final String location;
  final bool isAvailable;
  final String imageUrl;

  const Vehicle({
    required this.id,
    required this.name,
    required this.type,
    required this.pricePerDay,
    required this.location,
    this.isAvailable = true,
    this.imageUrl = '',
  });

  @override
  List<Object?> get props => [id, name, type, pricePerDay, location, isAvailable, imageUrl];
}
