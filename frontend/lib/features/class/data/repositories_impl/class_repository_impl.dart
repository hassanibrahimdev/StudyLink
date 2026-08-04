import 'package:study_link/features/class/data/data_sources/remote_class_data_source.dart';
import 'package:study_link/features/class/data/models/content_category_model.dart';
import 'package:study_link/features/class/data/models/student_model.dart';
import 'package:study_link/features/class/domain/entities/content_category.dart';
import 'package:study_link/features/class/domain/entities/student.dart';
import 'package:study_link/features/class/domain/repositories/class_repository.dart';

class ClassRepositoryImpl extends ClassRepository {
  final RemoteClassDataSource remoteClassDataSource;

  ClassRepositoryImpl({required this.remoteClassDataSource});

  @override
  Future<void> create({
    required String name,
    required String description,
    required bool isPrivate,
  }) async {
    await remoteClassDataSource.createClass(
      name: name,
      description: description,
      isPrivate: isPrivate,
    );
  }

  @override
  Future<List<dynamic>> getUserClasses() async {
    final response = await remoteClassDataSource.getUserClasses();
    return response;
  }

  @override
  Future<void> joinClass({required String code}) async {
    await remoteClassDataSource.joinClass(code: code);
  }

  @override
  Future<void> leaveClass({required String id}) async {
    await remoteClassDataSource.leaveClass(id: id);
  }

  @override
  Future<List<ContentCategory>> getClassCategories({
    required String classId,
  }) async {
    List<dynamic> response = await remoteClassDataSource.getClassCategories(
      classId: classId,
    );
    List<ContentCategory> categories = response
        .map((e) => ContentCategoryModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return categories;
  }

  @override
  Future<void> createCategoryContent({
    required String classId,
    required String name,
    required String? description,
  }) async {
    await remoteClassDataSource.createCategoryContent(
      classId: classId,
      name: name,
      description: description,
    );
  }

  @override
  Future<Student> getStudentInfo({required String classId}) async {
    Map<String,dynamic> response= await remoteClassDataSource.getStudentInfo(classId: classId);
    Student student = StudentModel.fromJson(response);
    return student;
  }
}
