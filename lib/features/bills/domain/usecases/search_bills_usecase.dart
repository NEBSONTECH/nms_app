import '../entities/bill.dart';
import '../repositories/bills_repository.dart';

class SearchBillsUseCase {
  final BillsRepository repository;

  SearchBillsUseCase(this.repository);

  Future<List<Bill>> call(String provider, String clientNumber) {
    return repository.searchBills(provider, clientNumber);
  }
}
