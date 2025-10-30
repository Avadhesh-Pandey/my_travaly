import 'dart:async';

import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInServices {
  final GoogleSignIn signIn = GoogleSignIn.instance;

  Future<GoogleSignInAccount?> signInWithGoogle() async {
    final completer = Completer<GoogleSignInAccount?>();

    try {
      await signIn.initialize(
        serverClientId: '709263449795-4u214qhmg7ihukc64b733ca1562f5870.apps.googleusercontent.com',
      );

      signIn.authenticationEvents.listen(
            (event) async {
          try {
            final user = await _handleAuthenticationEvent(event);
            if (!completer.isCompleted) {
              completer.complete(user);
            }
          } catch (e) {
            if (!completer.isCompleted) {
              completer.completeError(e);
            }
          }
        },
        onError: (e) {
          if (!completer.isCompleted) {
            completer.completeError(
                e is GoogleSignInException ? _errorMessageFromSignInException(e) : e
            );
          }
        },
      );

      signIn.attemptLightweightAuthentication();
    } catch (e) {
      if (!completer.isCompleted) {
        completer.completeError(e);
      }
    }

    return completer.future;
  }

  Future<bool> signOutWithGoogle() async {
    await GoogleSignIn.instance.disconnect();
    return true;
  }

  Future<GoogleSignInAccount?> _handleAuthenticationEvent(
      GoogleSignInAuthenticationEvent event) async
  {
    final GoogleSignInAccount? user = switch (event) {
      GoogleSignInAuthenticationEventSignIn() => event.user,
      GoogleSignInAuthenticationEventSignOut() => null,
    };
    return user;
  }

  String _errorMessageFromSignInException(GoogleSignInException e) {
    return switch (e.code) {
      GoogleSignInExceptionCode.canceled => 'Sign in cancelled.',
      _ => 'GoogleSignInException ${e.code}: ${e.description}',
    };
  }
}
