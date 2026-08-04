import 'package:equatable/equatable.dart';
import 'package:study_link/features/class/domain/entities/my_class.dart';

class MyClassesState extends Equatable {
  final bool isLoading;
  final bool isSuccess;
  final String error;
  final List<MyClass> myClasses;

  const MyClassesState({
    this.isLoading = false,
    this.isSuccess = false,
    this.error = "",
    this.myClasses = const [],
  });

  MyClassesState copyWith({
    bool? isLoading,
    bool? isSuccess,
    String? error,
    List<MyClass>? myClasses,
  }) {
    return MyClassesState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error ?? this.error,
      myClasses: myClasses ?? this.myClasses,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [isLoading, isSuccess, error, myClasses];
}
