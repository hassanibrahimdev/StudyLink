import 'package:study_link/features/auth/domain/repositories/auth_repository.dart';

class VerifyCodeUseCase {
  final AuthRepository authRepository;

  VerifyCodeUseCase({required this.authRepository});

  Future<void> call({required String code}) async {
    await authRepository.verifyCode(code: code);
  }
}
