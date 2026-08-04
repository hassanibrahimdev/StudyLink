import 'package:study_link/features/class/domain/entities/student.dart';

class StudentModel extends Student {
  StudentModel({
    required super.id,
    required super.classId,
    required super.userId,
    required super.role,
    required super.joinedAt,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: json["id"],
      classId: json["classId"],
      userId: json["userId"],
      role: json["role"],
      joinedAt: DateTime.parse(json["joinedAt"]),
    );
  }
}
