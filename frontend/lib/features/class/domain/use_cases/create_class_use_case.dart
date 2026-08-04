import 'package:study_link/features/class/domain/repositories/class_repository.dart';

class CreateClassUseCase {
  final ClassRepository classRepository;

  CreateClassUseCase({required this.classRepository});

  Future<void> call({
    required String name,
    required String description,
    required bool isPrivate,
  }) async {
    await classRepository.create(
      name: name,
      description: description,
      isPrivate: isPrivate,
    );
  }
}
