import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/user_model.dart';

class AuthLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String userKey = 'current_user';

  AuthLocalDataSource(this.sharedPreferences);

  Future<UserModel?> login(String phoneNumber, String pin) async {
    // Vérifier dans les comptes de test
    if (AppConstants.testAccounts.containsKey(phoneNumber) &&
        AppConstants.testAccounts[phoneNumber] == pin) {
      final user = UserModel(
        phoneNumber: phoneNumber,
        name: _getNameForNumber(phoneNumber),
        pin: pin,
      );
      
      // Sauvegarder l'utilisateur connecté
      await sharedPreferences.setString(userKey, user.phoneNumber);
      return user;
    }
    return null;
  }

  String _getNameForNumber(String phoneNumber) {
    switch (phoneNumber) {
      case '70123456':
        return 'OUEDRAOGO Jean';
      case '75987654':
        return 'KABORE Marie';
      case '76111222':
        return 'SAWADOGO Paul';
      case '77444555':
        return 'COMPAORE Alice';
      default:
        return 'Utilisateur';
    }
  }

  Future<void> logout() async {
    await sharedPreferences.remove(userKey);
  }

  UserModel? getCurrentUser() {
    final phoneNumber = sharedPreferences.getString(userKey);
    if (phoneNumber != null) {
      return UserModel(
        phoneNumber: phoneNumber,
        name: _getNameForNumber(phoneNumber),
        pin: AppConstants.testAccounts[phoneNumber] ?? '1234',
      );
    }
    return null;
  }
}
