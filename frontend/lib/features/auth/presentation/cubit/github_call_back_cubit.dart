import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/auth/domain/use_cases/github_auth_use_case.dart';
import 'package:study_link/features/auth/presentation/cubit/github_call_back_state.dart';

class GithubCallBackCubit extends Cubit<GithubCallBackState> {
  GithubCallBackCubit({required this.githubAuthUseCase})
    : super(GithubCallBackState());
  final GithubAuthUseCase githubAuthUseCase;

  Future<void> githubSignIn({required String code}) async {
    try {
      await githubAuthUseCase(code: code);
      emit(state.copyWith(isSuccess: true));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }
}
