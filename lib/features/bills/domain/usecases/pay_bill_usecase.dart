import '../repositories/bills_repository.dart';

class PayBillUseCase {
  final BillsRepository repository;

  PayBillUseCase(this.repository);

  Future<bool> call(String billId, String pin) {
    return repository.payBill(billId, pin);
  }
}
