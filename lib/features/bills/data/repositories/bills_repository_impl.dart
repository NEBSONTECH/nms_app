import '../../domain/entities/bill.dart';
import '../../domain/repositories/bills_repository.dart';
import '../datasources/bills_local_datasource.dart';

class BillsRepositoryImpl implements BillsRepository {
  final BillsLocalDataSource localDataSource;

  BillsRepositoryImpl(this.localDataSource);

  @override
  Future<List<Bill>> searchBills(String provider, String clientNumber) {
    return localDataSource.searchBills(provider, clientNumber);
  }

  @override
  Future<bool> payBill(String billId, String pin) {
    return localDataSource.payBill(billId, pin);
  }
}
