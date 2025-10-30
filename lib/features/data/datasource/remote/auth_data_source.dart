import 'dart:async';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:my_travaly/core/error/failure.dart';
import 'package:my_travaly/features/data/datasource/remote/firebase/google_signin_services.dart';

abstract class AuthGoogleDataSource {
  Future<GoogleSignInAccount?> signIn();
  Future<bool> signOut();
}

class AuthGoogleDataSourceImpl implements AuthGoogleDataSource {
  final GoogleSignInServices googleServices;

  AuthGoogleDataSourceImpl({
    required this.googleServices,
  });

  @override
  Future<GoogleSignInAccount?> signIn() async{
    try {
      GoogleSignInAccount? user = await googleServices.signInWithGoogle();
      if (user != null) {
        return user;
      } else {
        throw AuthFailure("Authorization not granted.");
      }
    } catch (e) {
      throw AuthFailure("Error during Google Sign-In: $e");
    }
  }

  @override
  Future<bool> signOut() async {
    try {
      return await googleServices.signOutWithGoogle();
    } catch (e) {
      throw AuthFailure("Error during Google Sign-Out: $e");
    }
  }
}
