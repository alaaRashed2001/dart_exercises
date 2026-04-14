///Create a Car class with fields for make and model.
///Override the toString() method so that printing the object returns
///"This car is a [make] [model]".

class Car {
  final String make;
  final String model;

  // Constructor
  Car(this.make, this.model);

  // Override toString method
  @override
  String toString() {
    return "This car is a $make $model";
  }
}