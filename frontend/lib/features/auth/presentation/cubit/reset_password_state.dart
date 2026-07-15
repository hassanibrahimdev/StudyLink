import 'package:equatable/equatable.dart';

class ResetPasswordState extends Equatable {
  final bool isLoading;
  final bool isSuccess;
  final int counter;
  final String error;

  const ResetPasswordState({
    this.isLoading = false,
    this.isSuccess = false,
    this.counter = 0,
    this.error = "",
  });

  ResetPasswordState copyWith({
    bool? isLoading,
    bool? isSuccess,
    int? counter,
    String? error,
  }) {
    return ResetPasswordState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      counter: counter ?? this.counter,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [isLoading, isSuccess, counter, error];
}
