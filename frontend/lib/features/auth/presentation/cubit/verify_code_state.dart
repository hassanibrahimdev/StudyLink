import 'package:equatable/equatable.dart';

class VerifyCodeState extends Equatable {
  final bool isLoading;
  final bool isSuccess;
  final int counter;
  final String? error;

  const VerifyCodeState({
    this.isLoading = false,
    this.isSuccess = false,
    this.counter = 0,
    this.error,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [isLoading, isSuccess, error, counter];

  VerifyCodeState copyWith({
    bool? isLoading,
    bool? isSuccess,
    int? counter,
    String? error,
  }) {
    return VerifyCodeState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      counter: counter ?? this.counter,
      error: error ?? this.error,
    );
  }
}
