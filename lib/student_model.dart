///Create a Student class that contains a String name and a List<int> grades.
///Implement a copyWith method that creates a deep copy of the student.
///Ensure that the list of grades in the new object is a new instance
///and not just a reference to the original list.

//الفكرة الأساسية هون مش بس ننسخ StudentModel، بل:
// نمنع مشاركة نفس المرجع (Reference) للقائمة بين الكائن الأصلي والنسخة

///For the Student class above,
///override operator == and hashCode.
///Two students should be considered equal if they have the same name and identical grades
///in their list. Self-correction: Comparing lists directly with == checks references,
///so you must implement a logic that compares list contents.

// عند عمل override للـ operator ==، لازم نراعي التالي:

// 1. التحقق من نفس المرجع (Reference Check)
// إذا كان الكائنين يشيران لنفس المكان في الذاكرة → نرجع true
// if (identical(this, other)) return true;

// 2. التحقق من النوع (Type Check)
// إذا كان الكائن الآخر ليس من نفس النوع → نرجع false مباشرة
// if (other is! StudentModel) return false;

// 3. المقارنة المنطقية (Logical Comparison)
// نقارن الخصائص الأساسية للكائن:
// - الاسم (name)
// - محتوى القائمة (grades) عنصر عنصر وليس reference
// إذا كانت متطابقة → نعتبر الكائنين متساويين
// return name == other.name &&
// _listEquals(grades, other.grades);

//أول خطوة بنقارن المرجع، بعدين النوع، وبعدها بنعمل deep comparison للبيانات نفسها،
// خصوصًا الـ List لأنه ما بينقارن بالمحتوى بشكل افتراضي

//بما أن عندنا List<int>، لازم ننتبه:
// == بين القوائم في Dart يقارن reference وليس المحتوى
// يعني لازم نقارن العناصر يدويًا للتأكد من أن القوائم متساوية في المحتوى وليس فقط في المرجع
class StudentModel {
  final String name;
  final int age;
  final List<int> grades;

  StudentModel(this.name, this.age, this.grades);
  @override
  bool operator ==(Object other) {
    // 1. نفس المرجع
    if (identical(this, other)) return true;

    // 2. نفس النوع
    if (other is! StudentModel) return false;

    // 3. مقارنة الاسم + محتوى القائمة
    return name == other.name && _listEquals(grades, other.grades);
  }

  /// Helper function to compare list contents
  bool _listEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;

    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(name, Object.hashAll(grades));

  /// copyWith method (Deep Copy)
  StudentModel copyWith({String? name, int? age, List<int>? grades}) {
    return StudentModel(
      name ?? this.name,
      age ?? this.age,

      /// إنشاء List جديدة (Deep copy)
      grades != null ? List<int>.from(grades) : List<int>.from(this.grades),
    );
  }
  //ليش ما بنستخدم grades == other.grades ؟
  // grades == other.grades
  // لأنه:
  // يقارن الذاكرة مش المحتوى
  // كيف حلينا المشكلة؟
  // عملنا function اسمها _listEquals:
  // تقارن الطول أولًا
  // بعدها عنصر عنصر
  //hashCode مهم ليش؟
  // لأنه لازم:
  // إذا two objects متساويين بـ == لازم hashCode يكون نفس القيمة
  // عشان collections مثل:
  // Set
  // Map
  // ما يصير فيها تضارب.

  // في Dart، المساواة الافتراضية بين الكائنات تعتمد على المرجع،
  // لذلك عند التعامل مع Collections مثل List يجب تحويل المقارنة إلى deep comparison لضمان صحة منطق المساواة

  //في الـ copyWith بنستخدمه لإنشاء نسخة جديدة من الكائن بدون التأثير على الأصل.
  // لكن في حالة الـ List، لازم نعمل Deep Copy لأنه لو نسخنا المرجع مباشرة رح يصير مشاركة نفس البيانات بين الكائنين، وهذا ممكن يسبب bugs خطيرة.
  // لذلك استخدمت List.from لضمان أن كل Student عنده نسخة مستقلة من الدرجات.

  //حتى لو الكائن نفسه immutable، أي List داخله ممكن تكسر فكرة الـ immutability إذا ما عملنا deep copy
}
