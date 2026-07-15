import 'package:dio/dio.dart';

import '../../app_exception.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final exception = _mapError(err);

    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: exception,
      ),
    );
  }

  AppException _mapError(DioException e) {
    final response = e.response;
    final data = response?.data;

    if (response != null && data is Map) {
      final statusCode = response.statusCode;

      if (statusCode == 401) {
        return AppException(
          message: data['message'] ?? "Unauthorized",
          statusCode: 401,
          errorCode: 'UNAUTHORIZED',
        );
      }

      if (data['errors'] != null) {
        return AppException(
          message: _parseModelState(data['errors']),
          statusCode: statusCode ?? 500,
          errorCode: '',
        );
      }

      // 🧾 Generic server message
      return AppException(
        message: data['message'] ?? "Server error",
        statusCode: statusCode ?? 500,
        errorCode: data["errorCode"],
      );
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return AppException(
          message: "Connection timeout",
          statusCode: 500,
          errorCode: '',
        );

      case DioExceptionType.receiveTimeout:
        return AppException(
          message: "Server timeout",
          statusCode: 500,
          errorCode: '',
        );

      case DioExceptionType.connectionError:
        return AppException(
          message: "No internet connection",
          statusCode: 500,
          errorCode: '',
        );

      default:
        return AppException(
          message: "Unexpected error",
          statusCode: 500,
          errorCode: '',
        );
    }
  }

  String _parseModelState(Map<String, dynamic> errors) {
    return errors.values.expand((e) => e is List ? e : [e]).join('\n');
  }
}
