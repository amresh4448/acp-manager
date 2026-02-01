import 'package:acp_manager/app/modules/calculator/controllers/calculator_controller.dart';
import 'package:acp_manager/app/modules/quotation/controllers/quotation_controller.dart';
import 'package:acp_manager/app/widgets/app_button.dart';
import 'package:acp_manager/app/widgets/app_input.dart';
import 'package:acp_manager/app/widgets/app_scaffold.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class QuotationView extends GetView<QuotationController> {
  const QuotationView({super.key});

  @override
  Widget build(BuildContext context) {

    final calcCtrl = Get.put(CalculatorController());

    controller.setMaterial(calcCtrl.materialCost.value);

    return AppScaffold(
      pageTitle: "Quotation",
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
             AppInput(
              placeHolder: "Material Cost",
              hintText: "Enter material cost",
              controller: controller.materialCtrl,
              keyboardType: TextInputType.number,
            ),

            SizedBox(height: 16),
            AppInput(
              placeHolder: "Labour Cost",
              hintText: "Enter labour amount",
              controller: controller.labourCtrl,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 16),

            AppButton(
              text: "Generate Quotation",
              onPressed: () {
                final material = double.tryParse(controller.materialCtrl.text) ?? 0;
                final labour = double.tryParse(controller.labourCtrl.text) ?? 0;
                controller.setMaterial(material);
                controller.setLabour(labour);
              },
            ),

            const SizedBox(height: 24),

            Obx(() => _quoteRow("Material", controller.materialCost.value)),
            Obx(() => _quoteRow("Labour", controller.labourCost.value)),
            Obx(() => _quoteRow("GST (18%)", controller.gstAmount.value)),

            const Divider(height: 32),

            Obx(
              () => _quoteRow(
                "Total Payable",
                controller.totalAmount.value,
                isBold: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _quoteRow(String title, double value, {bool isBold = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 16)),
        Text(
          "₹ ${value.toStringAsFixed(2)}",
          style: TextStyle(
            fontSize: 17,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}

}
