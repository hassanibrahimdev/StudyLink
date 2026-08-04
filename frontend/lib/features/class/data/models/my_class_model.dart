import 'package:study_link/features/class/domain/entities/my_class.dart';

class MyClassModel extends MyClass {
  MyClassModel({
    required super.id,
    required super.name,
    required super.description,
    required super.joinCode,
    required super.isPrivate,
    required super.isArchived,
    required super.createdAt,
  });

  factory MyClassModel.fromJson(Map<String, dynamic> json) {
    return MyClassModel(
      id: json["id"],
      name: json["name"],
      description: json["description"],
      joinCode: json["joinCode"],
      isPrivate: json["isPrivate"],
      isArchived: json["isArchived"],
      createdAt: DateTime.parse(json["createdAt"]),
    );
  }
}
