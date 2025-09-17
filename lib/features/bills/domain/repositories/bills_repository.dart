import '../entities/bill.dart';

abstract class BillsRepository {
  Future<List<Bill>> searchBills(String provider, String clientNumber);
  Future<bool> payBill(String billId, String pin);
}
