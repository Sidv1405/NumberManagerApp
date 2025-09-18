import 'package:number_manager_app/number_manager.dart';

class SumEvenOperation {
  final NumberManager _numberManager;

  SumEvenOperation(this._numberManager);

  void sumEvenNumbers() {
    int sum = 0;
    for (var number in _numberManager.numbers) {
      if (number % 2 == 0) {
        sum += number;
      }
    }

    print("Tong so chan la $sum");
  }
}
