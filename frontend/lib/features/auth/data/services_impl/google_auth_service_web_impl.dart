import 'dart:async';

import 'package:study_link/features/auth/domain/services/google_auth_service.dart';
import 'package:web/web.dart' as web;

class GoogleAuthServiceWebImpl extends GoogleAuthService {
  static const String _webClientId =
      '1051216333777-on98qrkoqk3utl4vi43aerc40jecoeqg.apps.googleusercontent.com';

  @override
  Future<void> initialize() async {}

  @override
  Future<String?> signIn() async {
    final redirectUri = "http://localhost:5000/google-callback";
    final url =
        "https://accounts.google.com/o/oauth2/v2/auth"
        "?client_id=$_webClientId"
        "&redirect_uri=$redirectUri"
        "&response_type=code"
        "&scope=openid%20email%20profile"
        "&prompt=select_account";

    web.window.location.href = url;
    return null;
  }
}
GoogleAuthService createGoogleAuthService() {
  return GoogleAuthServiceWebImpl();
}