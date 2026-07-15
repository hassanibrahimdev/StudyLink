abstract class GoogleAuthService {
  Future<void> initialize();
  Future<String?> signIn();
  Future<void> signOut();
}