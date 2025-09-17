import '../entities/topup_offer.dart';
import '../repositories/topup_repository.dart';

class GetOffersUseCase {
  final TopUpRepository repository;

  GetOffersUseCase(this.repository);

  Future<List<TopUpOffer>> call(String operator) {
    return repository.getOffers(operator);
  }
}
