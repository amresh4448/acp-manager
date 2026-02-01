import 'package:flutter/material.dart';
import 'package:get/get.dart';


class Project {
  String client;
  String site;
  double totalArea;
  double totalAmount;

  Project({
    required this.client,
    required this.site,
    this.totalArea = 0,
    this.totalAmount = 0,
  });
}

class ProjectController extends GetxController {
  var projects = <Project>[].obs;
  final RxList<DateTime?> selectedDates = <DateTime?>[].obs;
  final client = TextEditingController();
  final site = TextEditingController();
  final slectedWorkTypes  = TextEditingController();
  final selectedDate  = TextEditingController();

  void addProject(String client, String site, String workType, String date) {
    projects.add(Project(client: client, site: site));
  }

  void updateCalculation(int index, double area, double amount) {
    projects[index].totalArea = area;
    projects[index].totalAmount = amount;
    projects.refresh();
  }

 final workTypes = <String>[
  'ACP Cladding',
  'Glass Glazing',
  'Aluminium Windows',
  'Aluminium Doors',
  'Office Partition',
  'Shop Front Elevation',
  'Curtain Wall',
  'Structural Glazing',
  'Canopy Work',
  'False Ceiling (Aluminium)',
  'Railing & Handrail',
  'Louvers Installation',
  'Sign Board Frame',
  'Skylight Work',
  'Composite Panel Roofing',
].obs;

}
