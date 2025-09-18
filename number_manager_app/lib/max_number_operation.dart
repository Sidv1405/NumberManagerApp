import 'package:number_manager_app/number_manager.dart';

class MaxNumberOperation {
  final NumberManager _numberManager;

  MaxNumberOperation(this._numberManager);

  void findMaxNumber() {
    int maxNum = _numberManager.numbers[0];

    for (var number in _numberManager.numbers) {
      if (number > maxNum) {
        maxNum = number;
      }
    }

    print("So lon nhat la $maxNum");
  }
}
