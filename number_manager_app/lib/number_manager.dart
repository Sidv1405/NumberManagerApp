import 'dart:io';

class NumberManager {
  final List<int> _numbers = [];

  void addNumbers() {
    stdout.write("Nhap so nguyen (cach nhau boi dau cach): ");
    String? input = stdin.readLineSync();

    if (input == null || input.trim().isEmpty) {
      print("khong co du lieu nhap vao");
      return;
    }

    List<String> parts = input.split(" ");
    for (var part in parts) {
      int? number = int.tryParse(part);
      if (number != null) {
        _numbers.add(number);
      }
    }

    print(
      "Da nhap ${parts.length} phan tu voi thu tu la ${parts.join(", ")} va chi co cac so duoc them vao la $_numbers",
    );
  }

  void displayNumbers() {
    if (_numbers.isEmpty) {
      print("Danh sach rong");
    } else {
      print("Danh sach la $_numbers");
    }
  }

  List<int> get numbers => List.unmodifiable(_numbers);
}
