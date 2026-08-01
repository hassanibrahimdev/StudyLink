import 'package:study_link/features/auth/data/data_sources/local_auth_data_source.dart';
import 'package:study_link/features/auth/data/data_sources/remote_auth_data_source.dart';
import 'package:study_link/features/auth/data/repositories_impl/auth_repository_impl.dart';
import 'package:study_link/features/auth/data/services_impl/github_auth_service_factory.dart';
import 'package:study_link/features/auth/data/services_impl/google_auth_service_factory.dart';
import 'package:study_link/features/auth/domain/services/github_auth_service.dart';
import 'package:study_link/features/auth/domain/services/google_auth_service.dart';
import 'package:study_link/features/auth/domain/use_cases/create_account_use_case.dart';
import 'package:study_link/features/auth/domain/use_cases/github_auth_use_case.dart';
import 'package:study_link/features/auth/domain/use_cases/google_auth_use_case.dart';
import 'package:study_link/features/auth/domain/use_cases/login_use_case.dart';
import 'package:study_link/features/auth/domain/use_cases/resend_code_use_case.dart';
import 'package:study_link/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:study_link/features/auth/domain/use_cases/verify_code_use_case.dart';
import 'package:study_link/features/auth/presentation/cubit/github_call_back_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/google_call_back_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/login_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/reset_password_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/verify_code_cubit.dart';

import '../../../core/injection_container.dart';
import '../domain/repositories/auth_repository.dart';

Future<void> authInjection() async {
  sl.registerLazySingleton<RemoteAuthDataSource>(
    () => RemoteAuthDataSource(apiClient: sl()),
  );
  sl.registerLazySingleton<LocalAuthDataSource>(() => LocalAuthDataSource());

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteAuthDataSource: sl(),
      localAuthDataSource: sl(),
    ),
  );

  final GoogleAuthService googleAuthService = createGoogleAuthService();
  final GithubAuthService githubAuthService = createGithubAuthService();
  await googleAuthService.initialize();

  sl.registerLazySingleton<GoogleAuthService>(() => googleAuthService);
  sl.registerLazySingleton<GithubAuthService>(() => githubAuthService);

  sl.registerLazySingleton<CreateAccountUseCase>(
    () => CreateAccountUseCase(authRepository: sl()),
  );
  sl.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(authRepository: sl()),
  );
  sl.registerLazySingleton<ResendCodeUseCase>(
    () => ResendCodeUseCase(authRepository: sl()),
  );
  sl.registerLazySingleton<VerifyCodeUseCase>(
    () => VerifyCodeUseCase(authRepository: sl()),
  );
  sl.registerLazySingleton<ResetPasswordUseCase>(
    () => ResetPasswordUseCase(authRepository: sl()),
  );
  sl.registerLazySingleton<GoogleAuthUseCase>(
    () => GoogleAuthUseCase(authRepository: sl()),
  );
  sl.registerLazySingleton<GithubAuthUseCase>(
    () => GithubAuthUseCase(authRepository: sl()),
  );

  sl.registerFactory(
    () => SignUpCubit(
      createAccountUseCase: sl(),
      googleAuthService: sl(),
      googleAuthUseCase: sl(),
      githubAuthService: sl(),
    ),
  );
  sl.registerFactory(() => GoogleCallBackCubit(googleAuthUseCase: sl()));
  sl.registerFactory(() => GithubCallBackCubit(githubAuthUseCase: sl()));
  sl.registerFactory(
    () => LoginCubit(
      loginUseCase: sl(),
      googleAuthService: sl(),
      googleAuthUseCase: sl(),
      githubAuthService: sl(),
    ),
  );
  sl.registerFactory(
    () => VerifyCodeCubit(resendCodeUseCase: sl(), verifyCodeUseCase: sl()),
  );
  sl.registerFactory(
    () => ResetPasswordCubit(
      resendCodeUseCase: sl(),
      localAuthDataSource: sl(),
      resetPasswordUseCase: sl(),
    ),
  );
}
