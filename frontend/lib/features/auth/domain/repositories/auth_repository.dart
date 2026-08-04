abstract class AuthRepository {
  Future<void> createAccount({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  });

  Future<String?> login({
    required String emailOrUsername,
    required String password,
  });

  Future<void> googleLogin({String? code, String? idToken});
  Future<void> githubLogin({required String code});

  Future<void> resendCode();

  Future<void> verifyCode({required String code});

  Future<void> resetPassword({
    required String email,
    required String password,
    required String confirmPassword,
    required String code,
  });
}
