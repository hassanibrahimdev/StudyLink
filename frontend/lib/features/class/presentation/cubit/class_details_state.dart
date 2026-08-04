import 'package:equatable/equatable.dart';
import 'package:study_link/features/class/domain/entities/content_category.dart';
import 'package:study_link/features/class/domain/entities/student.dart';

class ClassDetailsState extends Equatable {
  final bool isLoading;
  final bool isSuccess;
  final bool isLeaved;
  final String error;
  final List<ContentCategory> categories;
  final Student? student;

  const ClassDetailsState({
    this.isLoading = false,
    this.isSuccess = false,
    this.error = "",
    this.isLeaved = false,
    this.categories = const [],
    this.student,
  });

  ClassDetailsState copyWith({
    bool? isLoading,
    bool? isSuccess,
    bool? isLeaved,
    String? error,
    List<ContentCategory>? categories,
    Student? student,
  }) {
    return ClassDetailsState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      isLeaved: isLeaved ?? this.isLeaved,
      error: error ?? this.error,
      categories: categories ?? this.categories,
      student: student ?? this.student,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
    isLoading,
    isSuccess,
    error,
    isLeaved,
    categories,
    student,
  ];
}
