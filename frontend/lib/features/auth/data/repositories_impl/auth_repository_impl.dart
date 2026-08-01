import 'package:study_link/features/auth/data/data_sources/local_auth_data_source.dart';
import 'package:study_link/features/auth/data/data_sources/remote_auth_data_source.dart';
import 'package:study_link/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  final RemoteAuthDataSource remoteAuthDataSource;
  final LocalAuthDataSource localAuthDataSource;

  AuthRepositoryImpl({
    required this.remoteAuthDataSource,
    required this.localAuthDataSource,
  });

  @override
  Future<void> createAccount({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    await remoteAuthDataSource.createAccount(
      firstName: firstName,
      lastName: lastName,
      username: username,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );
  }

  @override
  Future<String?> login({
    required String emailOrUsername,
    required String password,
  }) async {
    Map<String, dynamic> response = await remoteAuthDataSource.login(
      emailOrUsername: emailOrUsername,
      password: password,
    );
    if (response["email"] != null) {
      await localAuthDataSource.saveString(
        key: "email",
        value: response["email"],
      );
      return response["code"];
    }

    await _storeUserCredentials(response);
    return null;
  }

  @override
  Future<void> googleLogin({String? code, String? idToken}) async {
    Map<String, dynamic> response = await remoteAuthDataSource.googleLogin(
      code: code,
      idToken: idToken,
    );
    await _storeUserCredentials(response);
  }

  @override
  Future<void> githubLogin({required String code}) async {
    Map<String, dynamic> response = await remoteAuthDataSource.githubLogin(
      code: code,
    );
    await _storeUserCredentials(response);
  }

  @override
  Future<void> resendCode() async {
    String? email = await localAuthDataSource.getString(key: "email");
    if (email == null) {
      return;
    }
    await remoteAuthDataSource.resendCode(email: email);
  }

  @override
  Future<void> verifyCode({required String code}) async {
    String? email = await localAuthDataSource.getString(key: "email");
    if (email == null) {
      return;
    }
    Map<String, dynamic> response = await remoteAuthDataSource.verifyCode(
      email: email,
      code: code,
    );
    await _storeUserCredentials(response);
  }

  Future<void> _storeUserCredentials(Map<String, dynamic> response) async {
    await localAuthDataSource.saveString(
      key: "id",
      value: response["user"]["id"],
    );
    await localAuthDataSource.saveString(
      key: "firstName",
      value: response["user"]["firstName"],
    );
    await localAuthDataSource.saveString(
      key: "lastName",
      value: response["user"]["lastName"],
    );
    await localAuthDataSource.saveString(
      key: "username",
      value: response["user"]["username"],
    );
    await localAuthDataSource.saveString(
      key: "email",
      value: response["user"]["email"],
    );
    await localAuthDataSource.saveString(
      key: "profileImageUrl",
      value: response["user"]["profileImageUrl"] ?? "",
    );
    await localAuthDataSource.saveString(
      key: "bio",
      value: response["user"]["bio"] ?? "",
    );
    await localAuthDataSource.saveInt(
      key: "role",
      value: response["user"]["role"],
    );
    await localAuthDataSource.saveInt(
      key: "status",
      value: response["user"]["status"],
    );
    await localAuthDataSource.saveString(
      key: "createdAt",
      value: response["user"]["createdAt"],
    );
    await localAuthDataSource.saveString(
      key: "lastLoginAt",
      value: response["user"]["lastLoginAt"] ?? "",
    );
    await localAuthDataSource.saveString(
      key: "refreshToken",
      value: response["refreshToken"] ?? "",
    );
    await localAuthDataSource.saveString(
      key: "accessToken",
      value: response["accessToken"] ?? "",
    );
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String password,
    required String confirmPassword,
    required String code,
  }) async {
    await remoteAuthDataSource.resetPassword(
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      code: code,
    );
  }
}
