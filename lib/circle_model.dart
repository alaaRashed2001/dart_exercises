///Define a Circle class.
///Create a default constructor that takes a double radius.
///Then, create a named constructor Circle.unit()
///that redirects to the default constructor with a radius of 1.0.

class Circle {
  double radius;

  // Default constructor
  Circle(this.radius);

  // Named constructor
  Circle.unit() : this(1.0);
}


