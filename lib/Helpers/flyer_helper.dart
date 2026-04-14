import 'package:dart_exercises/bird_class.dart';

///Define a mixin called Flyer with a method void fly().
///Constrain this mixin using the on keyword so it can only be applied to subclasses of a Bird class.
///Create a Airplane class and try to apply the Flyer mixin. Does it work? Why or why not?.
mixin Flyer on BirdClass {
  void fly() {
    print("I can fly!");
  }
}
