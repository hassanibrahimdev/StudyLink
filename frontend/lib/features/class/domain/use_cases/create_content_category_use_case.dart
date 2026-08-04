import 'package:study_link/features/class/domain/repositories/class_repository.dart';

class CreateContentCategoryUseCase {
  final ClassRepository classRepository;

  CreateContentCategoryUseCase({required this.classRepository});

  Future<void> call({
    required String classId,
    required String name,
    required String? description,
  }) async {
    await classRepository.createCategoryContent(
      classId: classId,
      name: name,
      description: description,
    );
  }
}
