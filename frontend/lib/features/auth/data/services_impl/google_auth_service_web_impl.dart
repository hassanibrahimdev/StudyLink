import 'dart:async';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:study_link/features/auth/domain/services/google_auth_service.dart';

class GoogleAuthServiceWebImpl extends GoogleAuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  @override
  Future<void> initialize() async {

  }

  @override
  Future<String?> signIn() async {
    final GoogleSignInAccount account = await _googleSignIn.authenticate();

    final GoogleSignInAuthentication authentication = account.authentication;

    return authentication.idToken;
  }

  @override
  Future<void> signOut() async {
    await GoogleSignIn.instance.signOut();
  }
}
