import 'package:study_link/features/class/domain/entities/content_category.dart';
import 'package:study_link/features/class/domain/entities/student.dart';

abstract class ClassRepository {
  Future<void> create({
    required String name,
    required String description,
    required bool isPrivate,
  });

  Future<List<dynamic>> getUserClasses();

  Future<void> joinClass({required String code});

  Future<void> leaveClass({required String id});

  Future<List<ContentCategory>> getClassCategories({required String classId});

  Future<void> createCategoryContent({
    required String classId,
    required String name,
    required String? description,
  });

  Future<Student> getStudentInfo({required String classId});
}
