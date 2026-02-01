import 'package:flutter/material.dart';
import 'package:get/get.dart';


class QuotationController extends GetxController {
  final materialCost = 0.0.obs;
  final labourCost = 0.0.obs;
    final materialCtrl = TextEditingController();
    final labourCtrl = TextEditingController();

  final gstRate = 0.18; 
  final gstAmount = 0.0.obs;
  final totalAmount = 0.0.obs;

  void setMaterial(double value) {
    materialCost.value = value;
    _calculate();
  }

  void setLabour(double value) {
    labourCost.value = value;
    _calculate();
  }

  void _calculate() {
    final subTotal = materialCost.value + labourCost.value;
    gstAmount.value = subTotal * gstRate;
    totalAmount.value = subTotal + gstAmount.value;
  }

}
