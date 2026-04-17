import 'dart:convert';

List<TaskDataModel> welcomeFromJson(String str) => List<TaskDataModel>.from(
  json.decode(str).map((x) => TaskDataModel.fromJson(x)),
);

String welcomeToJson(List<TaskDataModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TaskDataModel {
  String id;
  String title;
  String discreption;
  String password;
  String assignedTo;
  String subtitle;

  TaskDataModel({
    required this.id,
    required this.title,
    required this.discreption,
    required this.password,
    required this.assignedTo,
    required this.subtitle,
  });

  factory TaskDataModel.fromJson(Map<String, dynamic> json) => TaskDataModel(
    id: json["id"],
    title: json["title"],
    discreption: json["discreption"],
    password: json["password"],
    assignedTo: json["assigned_to"],
    subtitle: json["subtitle"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "discreption": discreption,
    "password": password,
    "assigned_to": assignedTo,
    "subtitle": subtitle,
  };
}
