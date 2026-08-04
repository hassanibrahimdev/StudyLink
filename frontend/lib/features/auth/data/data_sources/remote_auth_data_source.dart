import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:study_link/core/network/api_client.dart';

class RemoteAuthDataSource {
  final ApiClient apiClient;

  RemoteAuthDataSource({required this.apiClient});

  Future<void> createAccount({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    await apiClient.post(
      "Auth/1/sign-up/local",
      deduplicate: true,
      options: Options(extra: {"noAuth": true}),
      data: {
        "firstName": firstName,
        "lastName": lastName,
        "username": username,
        "email": email,
        "password": password,
        "confirmPassword": confirmPassword,
      },
    );
  }

  Future<Map<String, dynamic>> login({
    required String emailOrUsername,
    required String password,
  }) async {
    return await apiClient.post(
      "Auth/1/login/local",
      deduplicate: true,
      options: Options(extra: {"noAuth": true}),
      data: {"emailOrUsername": emailOrUsername, "password": password},
    );
  }

  Future<void> resendCode({required String email}) async {
    await apiClient.post(
      "Auth/1/send-verify-code",
      deduplicate: true,
      options: Options(extra: {"noAuth": true}),
      data: {"email": email},
    );
  }

  Future<Map<String, dynamic>> verifyCode({
    required String email,
    required String code,
  }) async {
    return await apiClient.post(
      "Auth/1/verify-code",
      options: Options(extra: {"noAuth": true}),
      deduplicate: true,
      data: {"email": email, "code": code},
    );
  }

  Future<void> resetPassword({
    required String email,
    required String password,
    required String confirmPassword,
    required String code,
  }) async {
    await apiClient.patch(
      "Auth/1/reset-password",
      options: Options(extra: {"noAuth": true}),
      deduplicate: true,
      data: {
        "email": email,
        "password": password,
        "confirmPassword": confirmPassword,
        "code": code,
      },
    );
  }

  Future<Map<String, dynamic>> googleLogin({
    String? code,
    String? idToken,
  }) async {
    return await apiClient.post(
      "Auth/1/login/google",
      deduplicate: true,
      options: Options(extra: {"noAuth": true}),
      data: {"code": code, "idToken": idToken},
    );
  }

  Future<Map<String, dynamic>> githubLogin({required String code}) async {
    return await apiClient.post(
      "Auth/1/login/github",
      deduplicate: true,
      options: Options(extra: {"noAuth": true}),
      data: {"code": code, "platform": (kIsWeb) ? "Web" : "Mobile"},
    );
  }
}
