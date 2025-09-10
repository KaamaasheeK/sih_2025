import 'package:flutter/material.dart';

class DataModel extends ChangeNotifier {
  double? hpiValue;
  double? heiValue;

  void setHPI(double value) {
    hpiValue = value;
    notifyListeners();
  }

  void setHEI(double value) {
    heiValue = value;
    notifyListeners();
  }
}