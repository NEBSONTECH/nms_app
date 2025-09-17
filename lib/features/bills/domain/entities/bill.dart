import 'package:equatable/equatable.dart';

class Bill extends Equatable {
  final String id;
  final String provider;
  final String clientNumber;
  final String clientName;
  final double amount;
  final String status;
  final DateTime dueDate;
  final String period;

  const Bill({
    required this.id,
    required this.provider,
    required this.clientNumber,
    required this.clientName,
    required this.amount,
    required this.status,
    required this.dueDate,
    required this.period,
  });

  @override
  List<Object?> get props => [
        id,
        provider,
        clientNumber,
        clientName,
        amount,
        status,
        dueDate,
        period,
      ];
}
