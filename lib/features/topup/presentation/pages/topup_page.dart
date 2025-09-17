import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/validators.dart';
import '../bloc/topup_bloc.dart';
import '../bloc/topup_event.dart';
import '../bloc/topup_state.dart';

class TopUpPage extends StatefulWidget {
  const TopUpPage({super.key});

  @override
  State<TopUpPage> createState() => _TopUpPageState();
}

class _TopUpPageState extends State<TopUpPage> {
  final _phoneController = TextEditingController();
  String? _selectedOperator;
  String? _selectedOfferId;
  final List<String> _favorites = ['70123456', '75987654', '76111222'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recharge téléphone'),
        backgroundColor: AppTheme.primary,
      ),
      body: BlocConsumer<TopUpBloc, TopUpState>(
        listener: (context, state) {
          if (state is TopUpSuccess) {
            _showSuccessDialog(state.transactionId);
          } else if (state is TopUpError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppTheme.error,
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Numéro à recharger',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          maxLength: 8,
                          decoration: const InputDecoration(
                            labelText: 'Numéro de téléphone',
                            hintText: '70123456',
                            prefixIcon: Icon(Icons.phone),
                            prefixText: '+226 ',
                          ),
                          onChanged: (value) {
                            if (value.length >= 2) {
                              final operator = Validators.getOperatorFromNumber(value);
                              if (operator.isNotEmpty && operator != _selectedOperator) {
                                setState(() {
                                  _selectedOperator = operator;
                                });
                                context.read<TopUpBloc>().add(LoadOffers(operator));
                              }
                            }
                          },
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Favoris:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          children: _favorites.map((number) {
                            return ActionChip(
                              label: Text(number),
                              onPressed: () {
                                _phoneController.text = number;
                                final operator = Validators.getOperatorFromNumber(number);
                                setState(() {
                                  _selectedOperator = operator;
                                });
                                context.read<TopUpBloc>().add(LoadOffers(operator));
                              },
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_selectedOperator != null) ...[
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.sim_card,
                                color: _getOperatorColor(_selectedOperator!),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Opérateur: $_selectedOperator',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (state is TopUpLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(),
                    ),
                  ),
                if (state is TopUpOffersLoaded) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Offres disponibles',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...state.offers.map((offer) {
                    final fees = offer.amount * 0.05;
                    final total = offer.amount + fees;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: RadioListTile<String>(
                        value: offer.id,
                        groupValue: _selectedOfferId,
                        onChanged: (value) {
                          setState(() {
                            _selectedOfferId = value;
                          });
                        },
                        title: Text(
                          offer.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Bonus: ${offer.bonus}'),
                            Text('Validité: ${offer.validity} jours'),
                            Text(
                              'Total avec frais (5%): ${total.toStringAsFixed(0)} FCFA',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primary,
                              ),
                            ),
                          ],
                        ),
                        secondary: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${offer.amount.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const Text(
                              'FCFA',
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _selectedOfferId != null
                        ? () => _showConfirmationDialog()
                        : null,
                    icon: const Icon(Icons.send),
                    label: const Text('Recharger'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Color _getOperatorColor(String operator) {
    switch (operator) {
      case 'Orange':
        return Colors.orange;
      case 'Telecel':
        return Colors.red;
      case 'Coris':
        return Colors.green;
      default:
        return AppTheme.primary;
    }
  }

  void _showConfirmationDialog() {
    final pinController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmer la recharge'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Numéro: +226 ${_phoneController.text}'),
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
                context.read<TopUpBloc>().add(
                      RechargePhone(
                        _phoneController.text,
                        _selectedOfferId!,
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

  void _showSuccessDialog(String transactionId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: AppTheme.success, size: 30),
            SizedBox(width: 8),
            Text('Recharge réussie!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Le numéro ${_phoneController.text} a été rechargé avec succès.'),
            const SizedBox(height: 8),
            Text(
              'Référence: $transactionId',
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

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }
}
