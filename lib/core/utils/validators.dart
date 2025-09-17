class Validators {
  static bool isValidBurkinabeNumber(String number) {
    if (number.length != 8) return false;
    final prefix = number.substring(0, 2);
    return ['70', '75', '76', '77', '78'].contains(prefix);
  }
  
  static bool isValidPin(String pin) {
    return pin.length == 4 && int.tryParse(pin) != null;
  }
  
  static bool isValidAmount(String amount) {
    final parsed = double.tryParse(amount);
    return parsed != null && parsed > 0;
  }
  
  static bool isValidClientNumber(String number) {
    return number.length == 8 && int.tryParse(number) != null;
  }
  
  static String getOperatorFromNumber(String number) {
    if (number.length < 2) return '';
    final prefix = number.substring(0, 2);
    
    if (['70', '77'].contains(prefix)) return 'Orange';
    if (['75', '76'].contains(prefix)) return 'Telecel';
    if (prefix == '78') return 'Coris';
    return '';
  }
}
