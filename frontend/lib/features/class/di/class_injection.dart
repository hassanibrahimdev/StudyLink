import 'package:study_link/features/class/data/data_sources/remote_class_data_source.dart';
import 'package:study_link/features/class/domain/repositories/class_repository.dart';
import 'package:study_link/features/class/domain/use_cases/create_class_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/create_content_category_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/get_class_categories_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/get_student_info_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/join_class_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/leave_class_use_case.dart';
import 'package:study_link/features/class/domain/use_cases/view_class_use_case.dart';
import 'package:study_link/features/class/presentation/cubit/create_class_cubit.dart';
import 'package:study_link/features/class/presentation/cubit/my_classes_cubit.dart';

import '../../../core/injection_container.dart';
import '../data/repositories_impl/class_repository_impl.dart';
import '../presentation/cubit/class_details_cubit.dart';

Future<void> classInjection() async {
  sl.registerLazySingleton<RemoteClassDataSource>(
    () => RemoteClassDataSource(apiClient: sl()),
  );

  sl.registerLazySingleton<ClassRepository>(
    () => ClassRepositoryImpl(remoteClassDataSource: sl()),
  );

  sl.registerLazySingleton<CreateClassUseCase>(
    () => CreateClassUseCase(classRepository: sl()),
  );
  sl.registerLazySingleton<ViewClassUseCase>(
    () => ViewClassUseCase(classRepository: sl()),
  );
  sl.registerLazySingleton<JoinClassUseCase>(
    () => JoinClassUseCase(repository: sl()),
  );
  sl.registerLazySingleton<LeaveClassUseCase>(
    () => LeaveClassUseCase(classRepository: sl()),
  );
  sl.registerLazySingleton<GetClassCategoriesUseCase>(
    () => GetClassCategoriesUseCase(classRepository: sl()),
  );
  sl.registerLazySingleton<CreateContentCategoryUseCase>(
    () => CreateContentCategoryUseCase(classRepository: sl()),
  );
  sl.registerLazySingleton<GetStudentInfoUseCase>(
    () => GetStudentInfoUseCase(classRepository: sl()),
  );

  sl.registerFactory(() => CreateClassCubit(createClassUseCase: sl()));
  sl.registerFactory(
    () => MyClassesCubit(
      viewClassUseCase: sl(),
      joinClassUseCase: sl(),
      leaveClassUseCase: sl(),
    ),
  );
  sl.registerFactory(
    () => ClassDetailsCubit(
      leaveClassUseCase: sl(),
      getClassCategoriesUseCase: sl(),
      createContentCategoryUseCase: sl(),
      getStudentInfoUseCase: sl(),
    ),
  );
}
