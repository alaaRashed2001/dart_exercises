import 'dart:math';

/// 1. Define a typedef
/// Function takes two doubles and returns a double
typedef MathOperation = double Function(double a, double b);

/// 2. Callable class matching the signature
class PowerCalculator {
  /// call() makes the class callable like a function
  double call(double base, double exponent) {
    return pow(base, exponent).toDouble();
  }
}
//typedef
// typedef MathOperation = double Function(double a, double b);
// أي دالة تأخذ رقمين double وترجع double تعتبر MathOperation

// callable class
// double call(double base, double exponent)
// هذا يسمح لك:
// استخدام الكائن كأنه function


// typedef يعطينا type alias للدوال لزيادة readability،
// بينما callable classes تسمح لنا بمعاملة الكائن كأنه دالة عبر override لدالة call()
