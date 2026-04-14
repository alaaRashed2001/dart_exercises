void main() {
  int a = 10;
  int b = 0;
  try {
    // Attempt to divide by zero
    int result = a ~/ b; // Integer division
    print(result);
  } on IntegerDivisionByZeroException {
    // Specific handling for this exception
    print("⚠️ Cannot divide by zero. Please enter a valid number.");
  }catch (e) {
    print("⚠️ Error: $e");
    print("Please avoid dividing by zero.");
  }
  fetchUserData();


}
/// Exercise 13
/// Create a function that calls a mock API.
/// Use a try-catch block to capture any Exception. Inside the catch,
/// log the error to the console and then use the rethrow keyword.
/// Explain why rethrow is better than throw e in this scenario.

//نحاول تنفيذ API call
// إذا حدث خطأ:
// نلتقطه في catch
// نطبعه للتصحيح (logging)
// ثم نعيد رميه باستخدام rethrow

//  rethrow vs throw e
// throw e;
// يعيد رمي نفس الخطأ
// لكن يغير stack trace
// بنضيع مكان الخطأ الحقيقي في الكود

// rethrow;
// يعيد نفس الاستثناء كما هو
// يحافظ على:
// stack trace الأصلي
// مكان الخطأ الحقيقي

//استخدم rethrow لأنه يحافظ على الـ stack trace الأصلي،
// مما يساعدنا على تتبع مصدر الخطأ الحقيقي بدقة،
// بينما throw e يعيد إنشاء الخطأ ويضيع معلومات مهمة عن مكان حدوثه

// تخيل API فشل داخل service layer،
// وأنا فقط سجلته في log داخل repository، لكن ما زال لازم الـ UI layer تتعامل معاه
// — لذلك أستخدم rethrow بدل ما أقطع سلسلة الخطأ
Future<void> fetchUserData() async {
  try {
    // Mock API call
    await Future.delayed(Duration(seconds: 1));

    // Simulating an error coming from API
    throw Exception("Failed to fetch user data");

  } on Exception catch (e) {
    // Log the error locally
    print("❌ Error occurred: $e");

    // Rethrow the same exception to let upper layers handle it
    rethrow;
  }
}