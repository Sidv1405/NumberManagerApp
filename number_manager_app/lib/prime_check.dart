import 'package:number_manager_app/number_manager.dart';

class PrimeCheck {
  final List<int> _listPrimeNumbers = [];
  final NumberManager _numberManager;

  PrimeCheck(this._numberManager);

  void checkPrimeNumbers() {
    for (var number in _numberManager.numbers) {
      if (isPrime(number)) {
        _listPrimeNumbers.add(number);
      }
    }

    print("Danh sach cac so nguyen to la $_listPrimeNumbers");
  }

  bool isPrime(int number) {
    if (number < 2) return false;
    if (number == 2) return true;
    if (number % 2 == 0) return false;

    for (int i = 3; i <= number / 2; i += 2) {
      if (number % i == 0) return false;
    }
    return true;
  }
}
