import 'dart:async';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:study_link/features/auth/domain/services/google_auth_service.dart';

class GoogleAuthServiceWebImpl extends GoogleAuthService {
  static const String _webClientId =
      '1051216333777-on98qrkoqk3utl4vi43aerc40jecoeqg.apps.googleusercontent.com';

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Future<void>? _initializeFuture;

  Completer<GoogleSignInAccount>? _pendingSignIn;

  StreamSubscription<GoogleSignInAuthenticationEvent>? _authSubscription;

  @override
  Future<void> initialize() {
    return _initializeFuture ??= _initializeInternal();
  }

  @override
  Future<String?> signIn() async {
    await initialize();

    if (_pendingSignIn != null && !_pendingSignIn!.isCompleted) {
      final account = await _pendingSignIn!.future;
      return account.authentication.idToken;
    }

    _pendingSignIn = Completer<GoogleSignInAccount>();

    try {
      final account = await _pendingSignIn!.future;
      return account.authentication.idToken;
    } finally {
      _pendingSignIn = null;
    }
  }

  @override
  Future<void> signOut() async {
    _pendingSignIn?.completeError(
      const GoogleSignInException(
        code: GoogleSignInExceptionCode.interrupted,
        description: 'Sign-in cancelled: user signed out.',
      ),
    );
    _pendingSignIn = null;
    await _googleSignIn.signOut();
  }

  void dispose() {
    _authSubscription?.cancel();
    _authSubscription = null;
    _pendingSignIn = null;
  }

  Future<void> _initializeInternal() async {
    await _googleSignIn.initialize(clientId: _webClientId);

    // Subscribe to authentication events exactly once.
    _authSubscription = _googleSignIn.authenticationEvents.listen(
      _handleAuthenticationEvent,
      onError: _handleAuthenticationError,
    );

    _googleSignIn.attemptLightweightAuthentication();
  }

  void _handleAuthenticationEvent(GoogleSignInAuthenticationEvent event) {
    switch (event) {
      case GoogleSignInAuthenticationEventSignIn(:final user):
        if (_pendingSignIn != null && !_pendingSignIn!.isCompleted) {
          _pendingSignIn!.complete(user);
        }

      case GoogleSignInAuthenticationEventSignOut():
        // If sign-out occurs while a sign-in is pending, cancel it.
        if (_pendingSignIn != null && !_pendingSignIn!.isCompleted) {
          _pendingSignIn!.completeError(
            const GoogleSignInException(
              code: GoogleSignInExceptionCode.interrupted,
              description: 'Sign-in was cancelled.',
            ),
          );
        }
    }
  }

  void _handleAuthenticationError(Object error, StackTrace stackTrace) {
    if (_pendingSignIn != null && !_pendingSignIn!.isCompleted) {
      _pendingSignIn!.completeError(error, stackTrace);
    }
  }
}
