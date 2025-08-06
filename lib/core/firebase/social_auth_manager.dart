import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class SocialAuthManager {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// 🔹 Google Sign-In
  Future<UserCredential> signInWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;
      await googleSignIn.initialize(serverClientId: clientId);

      await googleSignIn.signOut();

      final googleUser = await googleSignIn.authenticate(scopeHint: ['email']);

      final googleAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.idToken,
        idToken: googleAuth.idToken,
      );

      return await _auth.signInWithCredential(credential);
    } catch (e) {
      print('Google sign-in error: $e');
      rethrow;
    }
  }

  /// 🔹 Facebook Sign-In
  Future<UserCredential> signInWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login();

      if (result.status == LoginStatus.success && result.accessToken != null) {
        final credential = FacebookAuthProvider.credential(
          result.accessToken!.tokenString,
        );
        return await _auth.signInWithCredential(credential);
      } else {
        throw FirebaseAuthException(
          code: 'FACEBOOK_LOGIN_FAILED',
          message: result.message ?? 'Facebook login failed',
        );
      }
    } catch (e) {
      print('Facebook sign-in error: $e');
      rethrow;
    }
  }

  /// 🔹 Apple Sign-In (iOS only or Android via Web flow)
  Future<UserCredential> signInWithApple1() async {
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      return await _auth.signInWithCredential(oauthCredential);
    } catch (e) {
      print('Apple sign-in error: $e');
      rethrow;
    }
  }

  Future<UserCredential> signInWithApple() async {
    try {
      final webAuth = WebAuthenticationOptions(
        clientId: 'de.perfect.weddingplanner.service',
        redirectUri: Uri.parse(
          'https://perfact-wedding-planner.firebaseapp.com/__/auth/handler',
        ),
      );

      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        webAuthenticationOptions: Platform.isAndroid ? webAuth : null,
      );

      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      return await _auth.signInWithCredential(oauthCredential);
    } catch (e) {
      rethrow;
    }
  }

  /// 🔸 Sign out from all providers
  Future<void> signOut() async {
    try {
      await GoogleSignIn.instance.signOut();
      // await FacebookAuth.instance.logOut();
      await _auth.signOut();
    } catch (e) {
      print('Sign out error: $e');
      rethrow;
    }
  }

  /// 🔸 Current Firebase user
  User? get user => _auth.currentUser;
}
