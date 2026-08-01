import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/auth/domain/services/github_auth_service.dart';
import 'package:study_link/features/auth/domain/services/google_auth_service.dart';
import 'package:study_link/features/auth/domain/use_cases/create_account_use_case.dart';
import 'package:study_link/features/auth/domain/use_cases/google_auth_use_case.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit({
    required this.createAccountUseCase,
    required this.googleAuthService,
    required this.googleAuthUseCase,
    required this.githubAuthService,
  }) : super(SignUpInitial());
  final CreateAccountUseCase createAccountUseCase;
  final GoogleAuthService googleAuthService;
  final GoogleAuthUseCase googleAuthUseCase;
  final GithubAuthService githubAuthService;

  Future<void> createAccount({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    emit(SignUpLoading());
    try {
      await createAccountUseCase(
        firstName: firstName,
        lastName: lastName,
        username: username,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
      );

      emit(SignUpSuccessViaEmail());
    } catch (e) {
      emit(SignUpFailure(error: e.toString()));
    }
  }

  Future<void> googleSignInWeb() async {
    try {
      emit(SignUpLoading());
      await googleAuthService.signIn();
    } catch (e) {
      emit(SignUpFailure(error: e.toString()));
    }
  }

  Future<void> googleSignInMobile() async {
    try {
      emit(SignUpLoading());
      String? idToken = await googleAuthService.signIn();
      await googleAuthUseCase(idToken: idToken);

      emit(SignUpSuccess());
    } catch (e) {
      emit(SignUpFailure(error: e.toString()));
    }
  }

  Future<void> githubSignIn() async {
    try {
      await githubAuthService.signIn();
    } catch (e) {
      emit(SignUpFailure(error: e.toString()));
    }
  }

  void setError({required String error}) {
    emit(SignUpFailure(error: error));
  }
}
