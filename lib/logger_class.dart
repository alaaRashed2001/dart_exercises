class Logger {
  // static instance واحدة فقط
  static final Logger _instance = Logger._internal();

  // Factory constructor يرجّع نفس instance دائمًا
  factory Logger() {
    return _instance;
  }

  // Constructor خاص (private)
  Logger._internal();

  void log(String message) {
    print("[LOG] $message");
  }
}