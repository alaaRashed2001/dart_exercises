///Create an abstract class Shape with an abstract method double area().
///Create a Square class that extends Shape and a Rectangle class
///that implements Shape. Explain why Rectangle is forced to override area()
///while a concrete subclass of Shape might not be if it were also abstract.

abstract class Shape {
  double area();
}

// باستخدام extends
class Square extends Shape {
  double side;

  Square(this.side);

  @override
  double area() {
    return side * side;
  }
}

// باستخدام implements
class Rectangle implements Shape {
  double width;
  double height;

  Rectangle(this.width, this.height);

  // لازم نعمل override
  @override
  double area() {
    return width * height;
  }
}

// ليش Rectangle مجبور يعمل override ؟
// لأنه استخدم implements

//? extends:
// يرث الكود (implementation)
// ممكن ما تعمل override لكل الدوال

//? implements:
// يرث فقط الـsignature
// لازم تعمل override لكل شيء

//لما أستخدم implements، أنا بأخذ فقط شكل الدوال (API) بدون الكود،
// فأنا مجبر أكتب كل شيء من الصفر

// لماذا ممكن subclass من Shape ما يطبق area؟
// إذا كان subclass نفسه abstract، ما بيحتاج يطبق area لأنه ما بيتم إنشاء كائن منه مباشرة،
// بس أي subclass concrete لازم يطبق area.
//طالما الكلاس abstract → مش لازم يطبق الدوال
// أول كلاس concrete (عادي) → لازم يطبق