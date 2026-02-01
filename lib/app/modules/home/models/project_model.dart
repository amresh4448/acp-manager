class Project {
  String client;
  String site;
  double area;
  double materialCost;
  double labourCost;

  Project({
    required this.client,
    required this.site,
    this.area = 0,
    this.materialCost = 0,
    this.labourCost = 0,
  });
}
