import 'package:study_link/features/auth/domain/repositories/auth_repository.dart';

class GoogleAuthUseCase {
  final AuthRepository authRepository;

  GoogleAuthUseCase({required this.authRepository});

  Future<void> call({String? code, String? idToken}) async {
    await authRepository.googleLogin(code: code, idToken: idToken);
  }
}
