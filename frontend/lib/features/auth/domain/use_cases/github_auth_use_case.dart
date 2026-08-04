import 'package:study_link/features/auth/domain/repositories/auth_repository.dart';

class GithubAuthUseCase {
  final AuthRepository authRepository;

  GithubAuthUseCase({required this.authRepository});

  Future<void> call({required String code}) async {
    await authRepository.githubLogin(code: code);
  }
}
