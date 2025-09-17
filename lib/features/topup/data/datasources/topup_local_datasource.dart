import '../../domain/entities/topup_offer.dart';

class TopUpLocalDataSource {
  Future<List<TopUpOffer>> getOffers(String operator) async {
    await Future.delayed(const Duration(seconds: 1));
    
    switch (operator) {
      case 'Orange':
        return [
          const TopUpOffer(
            id: 'OR1',
            operator: 'Orange',
            name: 'Crédit 500 FCFA',
            amount: 500,
            bonus: '+10min appels',
            validity: 7,
          ),
          const TopUpOffer(
            id: 'OR2',
            operator: 'Orange',
            name: 'Pack 1000 FCFA',
            amount: 1000,
            bonus: '+100MB + 20min',
            validity: 15,
          ),
          const TopUpOffer(
            id: 'OR3',
            operator: 'Orange',
            name: 'Internet 2000 FCFA',
            amount: 2000,
            bonus: '1GB data',
            validity: 30,
          ),
        ];
      case 'Telecel':
        return [
          const TopUpOffer(
            id: 'TC1',
            operator: 'Telecel',
            name: 'Crédit 500 FCFA',
            amount: 500,
            bonus: '+5min appels',
            validity: 7,
          ),
          const TopUpOffer(
            id: 'TC2',
            operator: 'Telecel',
            name: 'Pack 1500 FCFA',
            amount: 1500,
            bonus: '+200MB + 30min',
            validity: 20,
          ),
        ];
      case 'Coris':
        return [
          const TopUpOffer(
            id: 'CO1',
            operator: 'Coris',
            name: 'Crédit 1000 FCFA',
            amount: 1000,
            bonus: '+15min appels',
            validity: 10,
          ),
          const TopUpOffer(
            id: 'CO2',
            operator: 'Coris',
            name: 'Internet 3000 FCFA',
            amount: 3000,
            bonus: '2GB data',
            validity: 60,
          ),
        ];
      default:
        return [];
    }
  }

  Future<bool> rechargePhone(String phoneNumber, String offerId, String pin) async {
    await Future.delayed(const Duration(seconds: 2));
    return pin == '1234';
  }
}
