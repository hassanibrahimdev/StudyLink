import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/class/domain/entities/my_class.dart';
import 'package:study_link/features/class/domain/use_cases/join_class_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/leave_class_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/view_class_use_case.dart';
import 'package:study_link/features/class/presentation/cubit/my_classes_state.dart';

import '../../data/models/my_class_model.dart';

class MyClassesCubit extends Cubit<MyClassesState> {
  MyClassesCubit({
    required this.viewClassUseCase,
    required this.joinClassUseCase,
    required this.leaveClassUseCase,
  }) : super(MyClassesState());
  final JoinClassUseCase joinClassUseCase;
  final ViewClassUseCase viewClassUseCase;
  final LeaveClassUseCase leaveClassUseCase;
  late List<MyClass> allClasses;
  late List<MyClass> filteredClasses;
  String filterType = "A-Z";
  String searchString = "";

  Future<void> getUserClasses() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      List<dynamic> response = await viewClassUseCase();
      allClasses = response
          .map((e) => MyClassModel.fromJson(e as Map<String, dynamic>))
          .toList();
      applyFilters();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void applyFilters() {
    filteredClasses = List.from(allClasses);
    if (searchString.isNotEmpty) {
      final query = searchString.toLowerCase();

      filteredClasses = filteredClasses.where((e) {
        return e.name.toLowerCase().contains(query) ||
            (e.description ?? "").toLowerCase().contains(query);
      }).toList();
    }

    switch (filterType) {
      case "A-Z":
        filteredClasses.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        break;
      case "Z-A":
        filteredClasses.sort(
          (a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()),
        );
        break;
    }
    emit(
      state.copyWith(
        myClasses: List.from(filteredClasses),
        error: "",
        isLoading: false,
        isSuccess: true,
      ),
    );
  }

  void setSearchString({required String search}) {
    searchString = search;
  }

  void setFilterType({required String type}) {
    filterType = type;
  }

  Future<void> joinClass({required String code}) async {
    emit(state.copyWith(isLoading: true));
    try {
      await joinClassUseCase(code: code);
      await getUserClasses();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> leaveClass({required String id}) async {
    emit(state.copyWith(isLoading: true, error: ""));
    try {
      await leaveClassUseCase(id: id);
      await getUserClasses();
    } catch (e) {
      emit(state.copyWith(error: e.toString(), isLoading: false));
    }
  }
}
