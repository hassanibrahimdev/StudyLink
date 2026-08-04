import 'package:study_link/features/class/domain/repositories/class_repository.dart';

class JoinClassUseCase {
  final ClassRepository repository;

  JoinClassUseCase({required this.repository});

  Future<void> call({required String code})async{
    await repository.joinClass(code:code);
  }
}