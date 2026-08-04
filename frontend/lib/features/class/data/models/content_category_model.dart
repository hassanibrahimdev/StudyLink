import 'package:study_link/features/class/domain/entities/content_category.dart';

class ContentCategoryModel extends ContentCategory {
  ContentCategoryModel({
    required super.id,
    required super.classId,
    required super.name,
    required super.description,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ContentCategoryModel.fromJson(Map<String, dynamic> json) {
    return ContentCategoryModel(
      id: json["id"],
      classId: json["classId"],
      name: json["name"],
      description: json["description"],
      createdAt: DateTime.parse(json["createdAt"]),
      updatedAt: json["updatedAt"] != null
          ? DateTime.parse(json["updatedAt"] as String)
          : null,
    );
  }
}
