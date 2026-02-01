import 'package:acp_manager/app/widgets/app_button.dart';
import 'package:acp_manager/app/widgets/app_input.dart';
import 'package:acp_manager/app/widgets/app_scaffold.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/calculator_controller.dart';

class CalculatorView extends GetView<CalculatorController> {
  const CalculatorView({super.key});
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<CalculatorController>();
    final w = TextEditingController();
    final h = TextEditingController();
    final r = TextEditingController();
    return AppScaffold(
      pageTitle: 'Measurement Calculator',
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 16),
            AppInput(placeHolder: "Width", hintText: "Width", controller: w),

            SizedBox(height: 16),
            AppInput(placeHolder: "Height", hintText: "Height", controller: h),
            SizedBox(height: 16),
            AppInput(
              placeHolder: "Rate per sq ft",
              hintText: "Rate per sq ft",
              controller: r,
            ),
            SizedBox(height: 16),
            AppButton(
              onPressed: () =>
                  ctrl.calculate(width: w.text, height: h.text, rate: r.text),
              text: "Calculate",
            ),

      SizedBox(height: 24),

Obx(
  () => Card(
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _resultRow(
            title: "Total Area",
            value: "${ctrl.area.value.toStringAsFixed(2)} sq ft",
          ),
          const Divider(height: 24),
          _resultRow(
            title: "Material Cost",
            value: "₹ ${ctrl.materialCost.value.toStringAsFixed(2)}",
            isBold: true,
          ),
        ],
      ),
    ),
  ),
),

          ],
        ),
      ),
    );
  }
}


Widget _resultRow({
  required String title,
  required String value,
  bool isBold = false,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey.shade700,
        ),
      ),
      Text(
        value,
        style: TextStyle(
          fontSize: 18,
          fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
        ),
      ),
    ],
  );
}
