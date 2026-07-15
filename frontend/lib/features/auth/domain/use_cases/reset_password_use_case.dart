import 'package:study_link/features/auth/domain/repositories/auth_repository.dart';

class ResetPasswordUseCase {
  final AuthRepository authRepository;

  ResetPasswordUseCase({required this.authRepository});

  Future<void> call({
    required String email,
    required String password,
    required String confirmPassword,
    required String code,
  }) async {
    await authRepository.resetPassword(
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      code: code,
    );
  }
}
