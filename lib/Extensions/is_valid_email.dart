///Write an extension method on the String class called isValidEmail.
///It should return true if the string contains an "@" symbol.
///Use this extension on a plain string variable without calling a static helper function.
extension StringExtensions on String {
  bool get isValidEmail {
    return contains("@");
  }
}