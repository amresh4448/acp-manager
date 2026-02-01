import 'package:acp_manager/app/modules/home/controllers/home_controller.dart';
import 'package:acp_manager/app/routes/app_pages.dart';
import 'package:acp_manager/app/widgets/app_button.dart';
import 'package:acp_manager/app/widgets/app_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      isLeading: true,
      pageTitle: "ACP Manager",
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            AppButton(
              height: 60,
              buttonIcon: Icons.add_circle,
              iconSize: 28,
              text: "Add Project",
              onPressed: () => Get.toNamed(Routes.ADD_PROJECT),
              width: double.maxFinite,
            ),
            SizedBox(height: 16),
            AppButton(
              height: 60,
              text: "All Projects",
              onPressed: () => Get.toNamed(Routes.PROJECT),
              width: double.maxFinite,
              iconSize: 28,
              buttonIcon: Icons.book,
            ),
            SizedBox(height: 16),

            AppButton(
              height: 60,
              text: "Masurement Calculator",
              onPressed: () => Get.toNamed(Routes.CALCULATOR),
              width: double.maxFinite,
              iconSize: 28,
              buttonIcon: Icons.calculate,
            ),
            SizedBox(height: 16),

            AppButton(
              height: 60,
              text: "Create Quotation",
              onPressed: () => Get.toNamed(Routes.QUOTATION),
              width: double.maxFinite,
              iconSize: 28,
              buttonIcon: Icons.text_snippet_outlined,
            ),
            SizedBox(height: 16),

            AppButton(
              height: 60,
              text: "Payments",
              onPressed: () => Get.toNamed(Routes.QUOTATION),
              width: double.maxFinite,
              iconSize: 28,
              buttonIcon: Icons.payment,
            ),
            SizedBox(height: 16),

            AppButton(
              height: 60,
              text: "Reports",
              onPressed: () => Get.toNamed(Routes.QUOTATION),
              width: double.maxFinite,
              iconSize: 28,
              buttonIcon: Icons.bar_chart_outlined,
            ),
          ],
        ),
      ),
    );
  }
}
