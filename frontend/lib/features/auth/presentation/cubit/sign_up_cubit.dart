import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/auth/domain/services/google_auth_service.dart';
import 'package:study_link/features/auth/domain/use_cases/create_account_use_case.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit({required this.createAccountUseCase, required this.googleAuthService}) : super(SignUpInitial());
  final CreateAccountUseCase createAccountUseCase;
  final GoogleAuthService googleAuthService;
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
  Future<void> googleSignIn()async{
    try{
      emit(SignUpLoading());
      String? idToken = await googleAuthService.signIn();
      print(idToken);
      emit(SignUpSuccess());
    }catch(e){
      print(e);
      emit(SignUpFailure(error: e.toString()));
    }
  }
}
