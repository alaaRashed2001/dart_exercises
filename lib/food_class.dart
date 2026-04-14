///Create a hierarchy of Food -> Pasta.
///Create a Chef class with a method void cook(Food f).
///Create a PastaChef subclass that overrides the method but only accepts Pasta.
///Use the covariant keyword to suppress the type error.


//المشكلة بدون covariant
// في الأصل عندك:
// void cook(Food f)
// يعني أي Chef لازم يقبل أي Food

// لكن في PastaChef نريد:
// نقول: "أنا أشتغل فقط على Pasta"

// وهنا Dart يعطينا خطأ لأنه يعتبر هذا:
// تضييق لنوع parameter في override

// الحل: covariant
// void cook(covariant Pasta f)
// ماذا يعني؟
// “أنا واعي أني قاعد أضيق النوع، وخلي المسؤولية علي”

// covariant يسمح لنا بتخصيص السلوك في subclasses عن طريق تضييق نوع المعامل،
// لكن مع الاعتراف بأن هذا قد يقلل من أمان النوع (type safety)، لذلك نستخدمه بحذر
// Chef عام يقدر يطبخ أي نوع أكل،
// PastaChef متخصص فقط في المعكرونة،
// لذلك نقيّد المدخلات لنوع معين باستخدام covariant
/// Base class
class Food {}

/// Subclass
class Pasta extends Food {}

/// Parent chef class
class Chef {
  void cook(Food f) {
    print("Cooking generic food");
  }
}

/// Specialized chef
class PastaChef extends Chef {
  @override
  void cook(covariant Pasta f) {
    print("Cooking delicious pasta 🍝");
  }
}