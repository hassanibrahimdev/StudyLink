import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/class/domain/use_cases/create_class_use_case.dart';
import 'package:study_link/features/class/presentation/cubit/create_class_state.dart';

class CreateClassCubit extends Cubit<CreateClassState> {
  CreateClassCubit({required this.createClassUseCase})
    : super(CreateClassState());
  final CreateClassUseCase createClassUseCase;

  Future<void> createClass({
    required String name,
    required String description,
    required bool isPrivate,
  }) async {
    emit(state.copyWith(isLoading: true, error: ""));
    try {
      await createClassUseCase(
        name: name,
        description: description,
        isPrivate: isPrivate,
      );
      emit(state.copyWith(isLoading: false, isSuccess: true, error: ""));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
