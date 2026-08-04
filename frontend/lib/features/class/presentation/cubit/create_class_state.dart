import 'package:equatable/equatable.dart';

class CreateClassState extends Equatable {
  final String error;
  final bool isLoading;
  final bool isSuccess;

  const CreateClassState({
    this.error = "",
    this.isSuccess = false,
    this.isLoading = false,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [error, isLoading, isSuccess];

  CreateClassState copyWith({bool? isLoading, bool? isSuccess, String? error}) {
    return CreateClassState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error ?? this.error,
    );
  }
}
