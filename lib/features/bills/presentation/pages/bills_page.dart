import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/bills_bloc.dart';
import '../bloc/bills_event.dart';
import '../bloc/bills_state.dart';

class BillsPage extends StatefulWidget {
  const BillsPage({super.key});

  @override
  State<BillsPage> createState() => _BillsPageState();
}

class _BillsPageState extends State<BillsPage> {
  final _clientNumberController = TextEditingController();
  String _selectedProvider = 'SONABEL';
  final List<String> _providers = ['SONABEL', 'ONEA', 'Canal+', 'Orange'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paiement de factures'),
        backgroundColor: AppTheme.primary,
      ),
      body: BlocConsumer<BillsBloc, BillsState>(
        listener: (context, state) {
          if (state is BillPaymentSuccess) {
            _showSuccessDialog(state.transactionId);
          } else if (state is BillsError) {
            _showSnackBar(state.message, AppTheme.error);
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSearchForm(state),
                const SizedBox(height: 16),
                if (state is BillsLoading)
                  const Center(child: CircularProgressIndicator()),
                if (state is BillsLoaded) ...[
                  const Text(
                    'Factures trouvées',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...state.bills.map(_buildBillCard),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  /// ---- FORMULAIRE DE RECHERCHE ----
  Widget _buildSearchForm(BillsState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Rechercher une facture',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedProvider,
              decoration: const InputDecoration(
                labelText: 'Fournisseur',
                prefixIcon: Icon(Icons.business),
              ),
              items: _providers
                  .map((provider) => DropdownMenuItem(
                        value: provider,
                        child: Text(provider),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedProvider = value);
                }
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _clientNumberController,
              keyboardType: TextInputType.number,
              maxLength: 8,
              decoration: const InputDecoration(
                labelText: 'Numéro client',
                hintText: '12345678',
                prefixIcon: Icon(Icons.account_circle),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: state is BillsLoading ? null : _onSearchPressed,
              icon: const Icon(Icons.search),
              label: const Text('Rechercher'),
            ),
          ],
        ),
      ),
    );
  }

  /// ---- LISTE DES FACTURES ----
  Widget _buildBillCard(dynamic bill) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              bill.status == 'En retard' ? AppTheme.error : AppTheme.warning,
          child: Icon(
            bill.status == 'En retard' ? Icons.warning : Icons.receipt,
            color: Colors.white,
          ),
        ),
        title: Text(
          '${bill.provider} - ${bill.period}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Client: ${bill.clientName}'),
            Text('N°: ${bill.clientNumber}'),
            Text(
              'Échéance: ${DateFormat('dd/MM/yyyy').format(bill.dueDate)}',
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${bill.amount.toStringAsFixed(0)} FCFA',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              bill.status,
              style: TextStyle(
                color:
                    bill.status == 'En retard' ? AppTheme.error : AppTheme.warning,
                fontSize: 12,
              ),
            ),
          ],
        ),
        onTap: () => _showPaymentDialog(bill.id, bill.amount),
      ),
    );
  }

  /// ---- ACTIONS ----
  void _onSearchPressed() {
    final clientNumber = _clientNumberController.text.trim();
    if (clientNumber.length == 8) {
      context.read<BillsBloc>().add(SearchBills(_selectedProvider, clientNumber));
    } else {
      _showSnackBar('Le numéro client doit contenir 8 chiffres', AppTheme.warning);
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color),
    );
  }

  /// ---- DIALOGS ----
  void _showPaymentDialog(String billId, double amount) {
    final pinController = TextEditingController();
    final fees = amount * 0.015;
    final total = amount + fees;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmer le paiement'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Montant: ${amount.toStringAsFixed(0)} FCFA'),
            Text('Frais (1.5%): ${fees.toStringAsFixed(0)} FCFA'),
            const Divider(),
            Text(
              'Total: ${total.toStringAsFixed(0)} FCFA',
              style: const TextStyle(fontWeight: FontWeight.bold),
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
                context.read<BillsBloc>().add(PayBill(billId, pinController.text));
                Navigator.pop(context);
              } else {
                _showSnackBar('Le code PIN doit contenir 4 chiffres', AppTheme.error);
              }
            },
            child: const Text('Payer'),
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
            Text('Paiement réussi!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Votre facture a été payée avec succès.'),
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
    _clientNumberController.dispose();
    super.dispose();
  }
}
