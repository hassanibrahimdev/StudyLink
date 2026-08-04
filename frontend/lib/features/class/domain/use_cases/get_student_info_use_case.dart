import 'package:study_link/features/class/domain/entities/student.dart';
import 'package:study_link/features/class/domain/repositories/class_repository.dart';

class GetStudentInfoUseCase {
  final ClassRepository classRepository;

  GetStudentInfoUseCase({required this.classRepository});

  Future<Student> call({required String classId}) async {
    return await classRepository.getStudentInfo(classId: classId);
  }
}
