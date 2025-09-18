import 'dart:io';

import 'package:number_manager_app/greeting.dart';
import 'package:number_manager_app/max_number_operation.dart';
import 'package:number_manager_app/number_manager.dart';
import 'package:number_manager_app/prime_check.dart';
import 'package:number_manager_app/sum_even_operation.dart';

class ConsoleApp {
  final NumberManager _numberManager = NumberManager();
  late final PrimeCheck _primeCheck;
  late final SumEvenOperation _sumEvenOperation;
  late final MaxNumberOperation _maxNumberOperation;
  final Greeting _greeting = Greeting();

  ConsoleApp() {
    _primeCheck = PrimeCheck(_numberManager);
    _sumEvenOperation = SumEvenOperation(_numberManager);
    _maxNumberOperation = MaxNumberOperation(_numberManager);
  }

  void run() {
    while (true) {
      _printMenu();

      stdout.write('Enter your choice: ');
      String? choice = stdin.readLineSync();

      if (choice == null) continue;
      switch (choice) {
        case '1':
          _numberManager.addNumbers();
          break;
        case '2':
          _numberManager.displayNumbers();
          break;
        case '3':
          _primeCheck.checkPrimeNumbers();
          break;
        case '4':
          _sumEvenOperation.sumEvenNumbers();
          break;
        case '5':
          _maxNumberOperation.findMaxNumber();
          break;
        case '6':
          _greeting.greetingUser();
          break;
        case '0':
          print("Thoat chuong trinh...");
          exit(0);
        default:
          print("Lua chon khong hop le, vui long thu lai");
      }
      print("");
    }
  }

  void _printMenu() {
    print("==Quan ly so nguyen==");
    print("1. Danh sach so nguyen");
    print("2. Hien thi danh sach");
    print("3. Kiem tra so nguyen to");
    print("4. Tinh tong cac so chan");
    print("5. Tim so lon nhat");
    print("6. Chao nguoi dung");
    print("0. Thoat");
  }
}
