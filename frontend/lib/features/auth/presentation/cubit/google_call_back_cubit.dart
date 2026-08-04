import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/auth/domain/use_cases/google_auth_use_case.dart';
import 'package:study_link/features/auth/presentation/cubit/google_call_back_state.dart';

class GoogleCallBackCubit extends Cubit<GoogleCallBackState> {
  GoogleCallBackCubit({required this.googleAuthUseCase})
    : super(GoogleCallBackState());
  final GoogleAuthUseCase googleAuthUseCase;

  Future<void> googleCallback({required String code}) async {
    try {
      await googleAuthUseCase(code: code);
      emit(state.copyWith(isSuccess: true));
    } catch (_) {
      emit(state.copyWith(isError: true));
    }
  }
}
