import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/class/domain/entities/content_category.dart';
import 'package:study_link/features/class/domain/entities/student.dart';
import 'package:study_link/features/class/domain/use_cases/create_content_category_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/get_class_categories_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/get_student_info_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/leave_class_use_case.dart';
import 'package:study_link/features/class/presentation/cubit/class_details_state.dart';

class ClassDetailsCubit extends Cubit<ClassDetailsState> {
  ClassDetailsCubit({
    required this.leaveClassUseCase,
    required this.getClassCategoriesUseCase,
    required this.createContentCategoryUseCase,
    required this.getStudentInfoUseCase,
  }) : super(ClassDetailsState());

  final LeaveClassUseCase leaveClassUseCase;
  final GetClassCategoriesUseCase getClassCategoriesUseCase;
  final CreateContentCategoryUseCase createContentCategoryUseCase;
  final GetStudentInfoUseCase getStudentInfoUseCase;
  Student? student;

  List<ContentCategory> allCategories = [];
  List<ContentCategory> searchedCategories = [];
  String searchString = "";

  Future<void> getContentCategory({required String id}) async {
    print("getContent Category is called");
    emit(state.copyWith(isLoading: true, error: ""));
    try {
      allCategories = await getClassCategoriesUseCase(classId: id);
      applySearch();
    } catch (e) {
      emit(state.copyWith(error: e.toString(), isLoading: false));
    }
  }

  void applySearch() {
    searchedCategories = List.from(allCategories);
    if (searchString.isNotEmpty) {
      final query = searchString.toLowerCase();

      searchedCategories = searchedCategories.where((e) {
        return e.name.toLowerCase().contains(query) ||
            (e.description ?? "").toLowerCase().contains(query);
      }).toList();
    }
    emit(
      state.copyWith(
        error: "",
        isSuccess: true,
        isLoading: false,
        categories: searchedCategories,
      ),
    );
  }

  void setSearchString({required String string}) {
    searchString = string;
  }

  Future<void> leaveClass({required String id}) async {
    emit(state.copyWith(isLoading: true, error: "", isSuccess: false));
    try {
      await leaveClassUseCase(id: id);
      emit(state.copyWith(isLeaved: true));
    } catch (e) {
      emit(
        state.copyWith(error: e.toString(), isSuccess: false, isLoading: false),
      );
    }
  }

  Future<void> createCategory({
    required String classId,
    required String name,
    required String? description,
  }) async {
    emit(state.copyWith(isLoading: true, error: "", isSuccess: false));
    try {
      await createContentCategoryUseCase(
        classId: classId,
        name: name,
        description: description,
      );
      emit(state.copyWith(isLoading: false, error: "", isSuccess: true));
    } catch (e) {
      emit(
        state.copyWith(error: e.toString(), isSuccess: false, isLoading: false),
      );
    }
  }

  Future<void> getStudentInfo({required String classId}) async {
    student = await getStudentInfoUseCase(classId: classId);
    emit(state.copyWith(student: student));
  }
}
