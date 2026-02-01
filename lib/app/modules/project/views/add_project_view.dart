import 'dart:developer';
import 'package:acp_manager/app/modules/project/controllers/project_controller.dart';
import 'package:acp_manager/app/routes/app_pages.dart';
import 'package:acp_manager/app/utils/app_colors.dart';
import 'package:acp_manager/app/widgets/app_button.dart';
import 'package:acp_manager/app/widgets/app_input.dart';
import 'package:acp_manager/app/widgets/app_scaffold.dart';
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddProjectView extends GetView<ProjectController> {
  AddProjectView({super.key});
  final controller = Get.put(ProjectController());
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<ProjectController>();

    return AppScaffold(
      pageTitle: "Add New Project",
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppInput(
              placeHolder: "Client Name",
              hintText: "Enter Client Name",
              controller: controller.client,
            ),
            SizedBox(height: 16),
            AppInput(
              placeHolder: "Site Address",
              hintText: "Enter Site Address",
              controller: controller.site,
            ),
            SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                "Work Type",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 8),

            CustomDropdown(
              decoration: CustomDropdownDecoration(
                closedBorder: BoxBorder.all(color: Colors.grey.shade400),
                closedBorderRadius: BorderRadius.circular(12),
              ),
              hintText: 'Enter Work Type',
              items: controller.workTypes,
              excludeSelected: false,
              onChanged: (value) {
                controller.slectedWorkTypes.text = value!;
                log('changing value to: $value');
              },
            ),
            SizedBox(height: 16),
            AppInput(
              prefixIcon: Icon(Icons.calendar_month),
              readOnly: true,
              placeHolder: "Start Date",
              hintText: "Enter Start Date",
              controller: controller.selectedDate,
              onTap: () async {
                final picked = await showDatePicker(
                  context: Get.context!,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2050),
                );

                if (picked != null) {
                  controller.selectedDates.assignAll([picked]);
                  controller.selectedDate.text = picked.toString().split(
                    ' ',
                  )[0];
                } else {
                  controller.selectedDates.clear();
                }
              },
            ),

            SizedBox(height: 32),
            AppButton(
              gradient: AppColors.gradientSuccess,
              onPressed: () {
                ctrl.addProject(
                  controller.client.text,
                  controller.site.text,
                  controller.slectedWorkTypes.text,
                  controller.selectedDate.text,
                );
                Get.toNamed(Routes.PROJECT);
              },
              text: "Save",
            ),
            SizedBox(height: 16),
            AppButton(
              onPressed: () {
                ctrl.addProject(
                  controller.client.text,
                  controller.site.text,
                  controller.slectedWorkTypes.text,
                  controller.selectedDate.text,
                );
                Get.back();
              },
              text: "Add Mesurement",
            ),
          ],
        ),
      ),
    );
  }
}
