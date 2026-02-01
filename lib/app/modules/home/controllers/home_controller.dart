import 'package:acp_manager/app/modules/home/models/project_model.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
    var projects = <Project>[].obs;

  var totalArea = 0.0.obs;
  var materialCost = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }



  void addProject(Project p) {
    projects.add(p);
  }

  void calculate(double width, double height, double rate) {
    totalArea.value = width * height;
    materialCost.value = totalArea.value * rate;
  }
}
