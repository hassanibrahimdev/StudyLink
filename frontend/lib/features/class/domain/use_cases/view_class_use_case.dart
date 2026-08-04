import 'package:study_link/features/class/domain/repositories/class_repository.dart';

class ViewClassUseCase {
  final ClassRepository classRepository;

  ViewClassUseCase({required this.classRepository});
  Future<List<dynamic>> call() async {
    return await classRepository.getUserClasses();
  }
}
