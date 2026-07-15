import 'package:study_link/features/auth/domain/repositories/auth_repository.dart';

class GoogleAuthUseCase {
  final AuthRepository authRepository;

  GoogleAuthUseCase({required this.authRepository});

  Future<void> call({required String idToken}) async {}
}
