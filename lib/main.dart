import 'package:dart_exercises/bird_class.dart';
import 'package:dart_exercises/logger_class.dart';
import 'package:dart_exercises/power_calculator.dart';

import 'Extensions/is_valid_email.dart';
import 'bank_account.dart';
import 'car_model.dart';

void main() {
  BankAccount account = BankAccount("John Doe", 500.0);
  //  لا يمكن الوصول لأنه private
  // account._balance = 500;

  // الحل الصحيح
  account.balance = 500;

  print(account.balance);

  //? Exercise 4
  final car = Car("Toyota", "Corolla");
  // Automatically calls toString()
  print(car);

  //? Exercise 7
  final bird = Sparrow();
  bird.fly();

  //? Exercise 8
  String email = "test@gmail.com";
  print(email.isValidEmail);

  //? Exercise 10
  var logger1 = Logger();
  var logger2 = Logger();

  logger1.log("Hello");
  //  نفس الكائن يتم إعادة استخدامه
  //  لا يتم إنشاء objects جديدة
  //  كل التطبيق يستخدم نفس Logger
  print(logger1 == logger2);

  //? Exercise 15
  final MathOperation op = PowerCalculator();

  final result = op(2, 3);

  print(result);
}
