import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/rental_bloc.dart';
import '../bloc/rental_event.dart';
import '../bloc/rental_state.dart';
import '../../domain/entities/vehicle.dart';

class RentalPage extends StatefulWidget {
  const RentalPage({super.key});

  @override
  State<RentalPage> createState() => _RentalPageState();
}

class _RentalPageState extends State<RentalPage> {
  DateTime? _startDate;
  DateTime? _endDate;
  String? _selectedType;
  final List<String> _vehicleTypes = ['Tous', 'Économique', '4x4', 'Moto', 'Luxe', 'Utilitaire'];

  @override
  void initState() {
    super.initState();
    context.read<RentalBloc>().add(const LoadVehicles());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Location de véhicules'),
        backgroundColor: AppTheme.primary,
      ),
      body: BlocConsumer<RentalBloc, RentalState>(
        listener: (context, state) {
          if (state is RentalSuccess) {
            _showSuccessDialog(state.bookingId);
          } else if (state is RentalError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppTheme.error,
              ),
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Card(
                            child: ListTile(
                              leading: const Icon(Icons.calendar_today),
                              title: const Text('Début'),
                              subtitle: Text(
                                _startDate != null
                                    ? DateFormat('dd/MM/yyyy').format(_startDate!)
                                    : 'Sélectionner',
                              ),
                              onTap: () => _selectDate(true),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Card(
                            child: ListTile(
                              leading: const Icon(Icons.calendar_today),
                              title: const Text('Fin'),
                              subtitle: Text(
                                _endDate != null
                                    ? DateFormat('dd/MM/yyyy').format(_endDate!)
                                    : 'Sélectionner',
                              ),
                              onTap: () => _selectDate(false),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _vehicleTypes.map((type) {
                          final isSelected = _selectedType == type ||
                              (type == 'Tous' && _selectedType == null);
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: FilterChip(
                              label: Text(type),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  _selectedType = type == 'Tous' ? null : type;
                                });
                                context.read<RentalBloc>().add(
                                      LoadVehicles(_selectedType),
                                    );
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: state is RentalLoading
                    ? const Center(child: CircularProgressIndicator())
                    : state is RentalVehiclesLoaded
                        ? ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: state.vehicles.length,
                            itemBuilder: (context, index) {
                              final vehicle = state.vehicles[index];
                              return _buildVehicleCard(vehicle);
                            },
                          )
                        : const Center(
                            child: Text('Aucun véhicule disponible'),
                          ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildVehicleCard(Vehicle vehicle) {
    final days = _startDate != null && _endDate != null
        ? _endDate!.difference(_startDate!).inDays + 1
        : 1;
    final totalPrice = vehicle.pricePerDay * days;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: Center(
              child: Icon(
                _getVehicleIcon(vehicle.type),
                size: 60,
                color: AppTheme.primary,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        vehicle.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.success.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        vehicle.type,
                        style: const TextStyle(
                          color: AppTheme.success,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      vehicle.location,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${vehicle.pricePerDay.toStringAsFixed(0)} FCFA/jour',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primary,
                          ),
                        ),
                        if (_startDate != null && _endDate != null)
                          Text(
                            'Total ($days jours): ${totalPrice.toStringAsFixed(0)} FCFA',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: _startDate != null && _endDate != null
                          ? () => _showRentalDialog(vehicle)
                          : null,
                      child: const Text('Réserver'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getVehicleIcon(String type) {
    switch (type) {
      case 'Moto':
        return Icons.two_wheeler;
      case '4x4':
        return Icons.terrain;
      case 'Luxe':
        return Icons.star;
      case 'Utilitaire':
        return Icons.local_shipping;
      default:
        return Icons.directions_car;
    }
  }

  Future<void> _selectDate(bool isStartDate) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (selectedDate != null) {
      setState(() {
        if (isStartDate) {
          _startDate = selectedDate;
          if (_endDate != null && _endDate!.isBefore(_startDate!)) {
            _endDate = null;
          }
        } else {
          if (_startDate != null && selectedDate.isAfter(_startDate!)) {
            _endDate = selectedDate;
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('La date de fin doit être après la date de début'),
              ),
            );
          }
        }
      });
    }
  }

  void _showRentalDialog(Vehicle vehicle) {
    final pinController = TextEditingController();
    final days = _endDate!.difference(_startDate!).inDays + 1;
    final totalPrice = vehicle.pricePerDay * days;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmer la réservation'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Véhicule: ${vehicle.name}'),
            Text('Du: ${DateFormat('dd/MM/yyyy').format(_startDate!)}'),
            Text('Au: ${DateFormat('dd/MM/yyyy').format(_endDate!)}'),
            Text('Durée: $days jours'),
            const Divider(),
            Text(
              'Total: ${totalPrice.toStringAsFixed(0)} FCFA',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: pinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 4,
              decoration: const InputDecoration(
                labelText: 'Code PIN',
                hintText: '****',
                prefixIcon: Icon(Icons.lock),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              if (pinController.text.length == 4) {
                context.read<RentalBloc>().add(
                      RentVehicle(
                        vehicle.id,
                        _startDate!,
                        _endDate!,
                        pinController.text,
                      ),
                    );
                Navigator.pop(context);
              }
            },
            child: const Text('Confirmer'),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(String bookingId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: AppTheme.success, size: 30),
            SizedBox(width: 8),
            Text('Réservation confirmée!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Votre réservation a été confirmée avec succès.'),
            const SizedBox(height: 8),
            Text(
              'Référence: $bookingId',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
