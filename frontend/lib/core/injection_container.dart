import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../features/auth/di/auth_injection.dart';
import 'network/api_client.dart';
import 'network/interceptors/error_interceptor.dart';
import 'network/request_deduplicator.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  await coreInit();
  await authInjection();
}

Future<void> coreInit() async {
  sl.registerLazySingleton(() => RequestDeduplicator());
  final baseOptions = BaseOptions(
    baseUrl: (kIsWeb) ? "http://localhost:5171/api/" : "http://192.168.10.12:5171/api/",
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
    headers: {'Content-Type': 'application/json'},
  );
  sl.registerLazySingleton<Dio>(() => Dio(baseOptions));
  sl.registerLazySingleton<ErrorInterceptor>(() => ErrorInterceptor());

  sl<Dio>().interceptors.addAll([
    sl<ErrorInterceptor>(),
  ]);

  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(dio: sl<Dio>(), deduplicator: sl<RequestDeduplicator>()),
  );
}
