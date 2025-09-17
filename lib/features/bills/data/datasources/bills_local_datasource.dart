import '../../domain/entities/bill.dart';

class BillsLocalDataSource {
  Future<List<Bill>> searchBills(String provider, String clientNumber) async {
    // Simuler un délai réseau
    await Future.delayed(const Duration(seconds: 1));
    
    // Retourner 2 factures simulées
    return [
      Bill(
        id: 'BILL001',
        provider: provider,
        clientNumber: clientNumber,
        clientName: 'OUEDRAOGO Jean Baptiste',
        amount: 15750,
        status: 'En attente',
        dueDate: DateTime.now().add(const Duration(days: 5)),
        period: 'Novembre 2024',
      ),
      Bill(
        id: 'BILL002',
        provider: provider,
        clientNumber: clientNumber,
        clientName: 'OUEDRAOGO Jean Baptiste',
        amount: 8500,
        status: 'En retard',
        dueDate: DateTime.now().subtract(const Duration(days: 10)),
        period: 'Octobre 2024',
      ),
    ];
  }

  Future<bool> payBill(String billId, String pin) async {
    // Simuler le paiement
    await Future.delayed(const Duration(seconds: 2));
    return pin == '1234';
  }
}
