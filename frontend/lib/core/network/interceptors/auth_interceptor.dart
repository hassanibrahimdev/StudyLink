import 'package:dio/dio.dart';
import 'package:study_link/core/local_data_source.dart';

class AuthInterceptor extends Interceptor {
  final LocalDataSource localDataSource;

  AuthInterceptor({required this.localDataSource});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final noAuth = options.extra['noAuth'] == true;
    if (noAuth) {
      return handler.next(options);
    }


    String? token = await localDataSource.getString(key: "accessToken") ?? "";
    if (token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
