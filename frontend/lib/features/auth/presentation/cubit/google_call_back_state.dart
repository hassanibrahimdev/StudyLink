import 'package:equatable/equatable.dart';

class GoogleCallBackState extends Equatable {
  final bool isSuccess;
  final bool isError;

  const GoogleCallBackState({this.isSuccess = false, this.isError = false});

  GoogleCallBackState copyWith({bool? isSuccess, bool? isError}) {
    return GoogleCallBackState(
      isSuccess: isSuccess ?? this.isSuccess,
      isError: isError ?? this.isError,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [isSuccess, isError];
}
