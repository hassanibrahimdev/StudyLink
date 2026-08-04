import 'package:google_sign_in/google_sign_in.dart';
import 'package:study_link/features/auth/domain/services/google_auth_service.dart';

class GoogleAuthServiceMobileImpl extends GoogleAuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  @override
  Future<void> initialize() async {
    await _googleSignIn.initialize(
      serverClientId:
          "1051216333777-on98qrkoqk3utl4vi43aerc40jecoeqg.apps.googleusercontent.com",
    );
  }

  @override
  Future<String?> signIn() async {
    final GoogleSignInAccount account = await _googleSignIn.authenticate();

    final GoogleSignInAuthentication authentication = account.authentication;

    return authentication.idToken;
  }
}

GoogleAuthService createGoogleAuthService() {
  return GoogleAuthServiceMobileImpl();
}
