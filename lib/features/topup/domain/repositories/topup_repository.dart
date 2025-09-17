import '../entities/topup_offer.dart';

abstract class TopUpRepository {
  Future<List<TopUpOffer>> getOffers(String operator);
  Future<bool> rechargePhone(String phoneNumber, String offerId, String pin);
}
