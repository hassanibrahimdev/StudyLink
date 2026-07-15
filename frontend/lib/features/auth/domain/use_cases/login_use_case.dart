import 'package:study_link/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository authRepository;

  LoginUseCase({required this.authRepository});

  Future<String?> call({
    required String emailOrUsername,
    required String password,
  }) async {
    return await authRepository.login(emailOrUsername: emailOrUsername, password: password);
  }
}
