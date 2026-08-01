import 'package:equatable/equatable.dart';

class GithubCallBackState extends Equatable {
  final String error;
  final bool isSuccess;

  const GithubCallBackState({this.error = "", this.isSuccess = false});

  @override
  // TODO: implement props
  List<Object?> get props => [isSuccess, error];

  GithubCallBackState copyWith({bool? isSuccess, String? error}) {
    return GithubCallBackState(
      isSuccess: isSuccess ?? this.isSuccess,
      error: error ?? this.error,
    );
  }
}
