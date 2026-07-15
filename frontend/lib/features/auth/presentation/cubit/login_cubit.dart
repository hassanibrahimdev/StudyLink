import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/core/app_exception.dart';
import 'package:study_link/features/auth/domain/services/google_auth_service.dart';
import 'package:study_link/features/auth/domain/use_cases/login_use_case.dart';
import 'package:study_link/features/auth/presentation/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.loginUseCase, required this.googleAuthService})
    : super(LoginInitial());
  final LoginUseCase loginUseCase;
  final GoogleAuthService googleAuthService;

  Future<void> login({
    required String emailOrUsername,
    required String password,
  }) async {
    emit(LoginLoading());
    try {
      String? code = await loginUseCase(
        emailOrUsername: emailOrUsername,
        password: password,
      );
      if (code != null && code == "EMAIL_NOT_VERIFIED") {
        emit(LoginEmailNotVerified());
        return;
      }
      emit(LoginSuccess());
    } on AppException catch (e) {
      emit(LoginFailure(error: e.message));
    }
  }

  Future<void> googleSignIn() async {
    String? token = await googleAuthService.signIn();
    print(token);
  }
}
