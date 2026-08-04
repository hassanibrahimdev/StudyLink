import 'package:study_link/features/class/domain/repositories/class_repository.dart';

class LeaveClassUseCase {
  final ClassRepository classRepository;

  LeaveClassUseCase({required this.classRepository});

  Future<void> call({required String id})async{
    await classRepository.leaveClass(id:id);
  }
}