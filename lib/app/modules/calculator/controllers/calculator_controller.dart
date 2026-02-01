import 'package:get/get.dart';


class CalculatorController extends GetxController {
  var area = 0.0.obs;
  var materialCost = 0.0.obs;

  void calculate({
    required String width,
    required String height,
    required String rate,
  }) {
    final w = double.tryParse(width) ?? 0;
    final h = double.tryParse(height) ?? 0;
    final r = double.tryParse(rate) ?? 0;

    area.value = w * h;
    materialCost.value = area.value * r;
  }
}
