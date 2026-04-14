///Create a file named bank_account.dart.
///Define a class BankAccount with a public String owner and
///a private double _balance.
///Create a second file main.dart and try to access or modify _balance directly.
///What error does the compiler give?

//
///Rewrite the BankAccount constructor using the "initializing formal"
///approach to set the owner and _balance immediately.
///Why is this approach preferred over setting variables in the constructor body?

//
///Add a setter for the _balance field in your BankAccount class.
///The setter should ensure that the balance can never be set to a negative value.
///If a negative value is passed, print a warning or set it to zero.
class BankAccount {
  // Public variable
  final String owner;

  // Private variable (accessible only داخل نفس الملف)
  double _balance;

  // Constructor using initializing formal
  // هذا الأسلوب أفضل لأنه:
  // 1. يقلل الأخطاء
  // 2. يختصر الكود
  // 3. يضمن تهيئة المتغيرات قبل استخدام الكلاس
  BankAccount(this.owner, this._balance);

  // Getter لقراءة الرصيد
  double get balance => _balance;

  // Setter مع validation
  // Setter with validation
  set balance(double value) {
    if (value < 0) {
      print("⚠️ Warning: Balance cannot be negative. Setting it to 0.");
      _balance = 0;
    } else {
      _balance = value;
    }
  }
}
