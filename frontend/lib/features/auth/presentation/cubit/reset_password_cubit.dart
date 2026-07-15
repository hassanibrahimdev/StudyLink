import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/core/app_exception.dart';
import 'package:study_link/features/auth/data/data_sources/local_auth_data_source.dart';
import 'package:study_link/features/auth/domain/use_cases/resend_code_use_case.dart';
import 'package:study_link/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:study_link/features/auth/presentation/cubit/reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit({
    required this.resendCodeUseCase,
    required this.localAuthDataSource,
    required this.resetPasswordUseCase,
  }) : super(ResetPasswordState());
  final ResendCodeUseCase resendCodeUseCase;
  final LocalAuthDataSource localAuthDataSource;
  final ResetPasswordUseCase resetPasswordUseCase;

  Timer? _timer;

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }

  void startCounter() {
    _timer?.cancel();

    emit(state.copyWith(counter: 120));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.counter <= 1) {
        timer.cancel();
        emit(state.copyWith(counter: 0));
      } else {
        emit(state.copyWith(counter: state.counter - 1));
      }
    });
  }

  Future<void> resendCode({required String email}) async {
    emit(state.copyWith(isLoading: true));
    try {
      String? e = await localAuthDataSource.getString(key: "email");
      if (e == null || e != email) {
        await localAuthDataSource.saveString(key: "email", value: email);
      }
      await resendCodeUseCase();
      emit(state.copyWith(isLoading: false));
    } on AppException catch (e) {
      emit(state.copyWith(error: e.toString(), isLoading: false));
    }
  }

  Future<void> resetPassword({
    required String email,
    required String password,
    required String confirmPassword,
    required String code,
  }) async {
    emit(state.copyWith(isLoading: true));
    try {
      await resetPasswordUseCase(
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        code: code,
      );
      emit(state.copyWith(isLoading: false, isSuccess: true));
    } on AppException catch (e) {
      emit(
        state.copyWith(isLoading: false, isSuccess: false, error: e.toString()),
      );
    }
  }
}
