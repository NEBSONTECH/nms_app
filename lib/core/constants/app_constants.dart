class AppConstants {
  static const String appName = 'NMS Multi-Service';
  static const String currency = 'FCFA';
  static const String countryCode = '+226';
  static const String country = 'Burkina Faso';
  
  // Préfixes opérateurs
  static const List<String> orangePrefixes = ['70', '77'];
  static const List<String> telecelPrefixes = ['75', '76'];
  static const List<String> corisPrefixes = ['78'];
  
  // Comptes de test
  static const Map<String, String> testAccounts = {
    '70123456': '1234',
    '75987654': '5678',
    '76111222': '9999',
    '77444555': '0000',
  };
  
  // Coordonnées Ouagadougou
  static const Map<String, Map<String, double>> locations = {
    'Ouagadougou Centre': {'lat': 12.3714, 'lng': -1.5197},
    'Ouagadougou Sud': {'lat': 12.3514, 'lng': -1.5297},
    'Gounghin': {'lat': 12.3840, 'lng': -1.5375},
    'Zone du Bois': {'lat': 12.3518, 'lng': -1.5247},
    'Secteur 15': {'lat': 12.3639, 'lng': -1.5341},
  };
}
