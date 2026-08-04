import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/core/app_exception.dart';
import 'package:study_link/features/auth/domain/use_cases/resend_code_use_case.dart';
import 'package:study_link/features/auth/domain/use_cases/verify_code_use_case.dart';
import 'package:study_link/features/auth/presentation/cubit/verify_code_state.dart';

class VerifyCodeCubit extends Cubit<VerifyCodeState> {
  VerifyCodeCubit({
    required this.resendCodeUseCase,
    required this.verifyCodeUseCase,
  }) : super(VerifyCodeState());
  final ResendCodeUseCase resendCodeUseCase;
  final VerifyCodeUseCase verifyCodeUseCase;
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

  Future<void> resendCode() async {
    await resendCodeUseCase();
  }

  Future<void> verifyCode({required String code}) async {
    try {
      emit(state.copyWith(isLoading: true));
      await verifyCodeUseCase(code: code);
      emit(state.copyWith(isLoading: false, isSuccess: true));
    } on AppException catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
