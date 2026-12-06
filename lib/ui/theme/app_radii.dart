import 'package:flutter/painting.dart';

class AppRadii {
  const AppRadii._();

  static const double s = 10;
  static const double m = 16;
  static const double l = 20;

  static const BorderRadius small = BorderRadius.all(Radius.circular(s));
  static const BorderRadius medium = BorderRadius.all(Radius.circular(m));
  static const BorderRadius large = BorderRadius.all(Radius.circular(l));
}
