class TodoModel {
  String title, subtitle, description;
  bool status;
  int id;
  TodoModel(
    this.id, {
    required this.title,
    required this.subtitle,
    required this.description,
    this.status = false,
  });
}
