import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/core/app_exception.dart';
import 'package:study_link/features/auth/domain/services/github_auth_service.dart';
import 'package:study_link/features/auth/domain/services/google_auth_service.dart';
import 'package:study_link/features/auth/domain/use_cases/google_auth_use_case.dart';
import 'package:study_link/features/auth/domain/use_cases/login_use_case.dart';
import 'package:study_link/features/auth/presentation/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({
    required this.loginUseCase,
    required this.googleAuthService,
    required this.googleAuthUseCase,
    required this.githubAuthService,
  }) : super(LoginInitial());
  final LoginUseCase loginUseCase;
  final GoogleAuthService googleAuthService;
  final GoogleAuthUseCase googleAuthUseCase;
  final GithubAuthService githubAuthService;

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

  Future<void> googleSignInWeb() async {
    try {
      emit(LoginLoading());
      await googleAuthService.signIn();
      emit(LoginSuccess());
    } catch (e) {
      emit(LoginFailure(error: e.toString()));
    }
  }

  Future<void> googleSignInMobile() async {
    try {
      emit(LoginLoading());
      String? idToken = await googleAuthService.signIn();
      await googleAuthUseCase(idToken: idToken);

      emit(LoginSuccess());
    } catch (e) {
      emit(LoginFailure(error: e.toString()));
    }
  }

  Future<void> githubSignIn() async {
    try {
      await githubAuthService.signIn();
    } catch (e) {
      emit(LoginFailure(error: e.toString()));
    }
  }
}
