import 'package:study_link/features/auth/domain/repositories/auth_repository.dart';

class CreateAccountUseCase {
  final AuthRepository authRepository;

  CreateAccountUseCase({required this.authRepository});

  Future<void> call({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    await authRepository.createAccount(
      firstName: firstName,
      lastName: lastName,
      username: username,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );
  }
}
