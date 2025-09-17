import 'package:equatable/equatable.dart';

class TopUpOffer extends Equatable {
  final String id;
  final String operator;
  final String name;
  final double amount;
  final String bonus;
  final int validity;

  const TopUpOffer({
    required this.id,
    required this.operator,
    required this.name,
    required this.amount,
    required this.bonus,
    required this.validity,
  });

  @override
  List<Object?> get props => [id, operator, name, amount, bonus, validity];
}
