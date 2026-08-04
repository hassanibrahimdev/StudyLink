import 'package:equatable/equatable.dart';
abstract class SignUpState extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class SignUpInitial extends SignUpState{}
class SignUpLoading extends SignUpState{}
class SignUpFailure extends SignUpState {
  final String error;

  SignUpFailure({required this.error});
  @override
  // TODO: implement props
  List<Object?> get props => [error];
}
class SignUpSuccessViaEmail extends SignUpState{}
class SignUpSuccess extends SignUpState{}