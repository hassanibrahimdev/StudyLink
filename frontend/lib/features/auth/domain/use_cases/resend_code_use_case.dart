import 'package:study_link/features/auth/domain/repositories/auth_repository.dart';

class ResendCodeUseCase {
  final AuthRepository authRepository;

  ResendCodeUseCase({required this.authRepository});

  Future<void> call()async{
    await authRepository.resendCode();
  }
}