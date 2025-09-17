import '../../domain/entities/topup_offer.dart';
import '../../domain/repositories/topup_repository.dart';
import '../datasources/topup_local_datasource.dart';

class TopUpRepositoryImpl implements TopUpRepository {
  final TopUpLocalDataSource localDataSource;

  TopUpRepositoryImpl(this.localDataSource);

  @override
  Future<List<TopUpOffer>> getOffers(String operator) {
    return localDataSource.getOffers(operator);
  }

  @override
  Future<bool> rechargePhone(String phoneNumber, String offerId, String pin) {
    return localDataSource.rechargePhone(phoneNumber, offerId, pin);
  }
}
