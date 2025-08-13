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
      final credential = await _getGoogleCredential();

      return await _auth.signInWithCredential(credential);
    } catch (e) {
      logger.fine('Google sign-in error: $e');
      rethrow;
    }
  }

  Future<AuthCredential> _getGoogleCredential() async {
    final GoogleSignIn googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize(serverClientId: clientId);

    await googleSignIn.signOut();
    await _auth.signOut();

    final googleUser = await googleSignIn.authenticate(scopeHint: ['email']);
    final googleAuth = await googleUser.authentication;

    return GoogleAuthProvider.credential(
      accessToken: googleAuth.idToken,
      idToken: googleAuth.idToken,
    );
  }

  /// 🔹 Facebook Sign-In
  Future<UserCredential> signInWithFacebook() async {
    try {
      final credential = await _getFacebookCredential();
      return await _auth.signInWithCredential(credential);
    } catch (e) {
      logger.fine('Facebook sign-in error: $e');
      rethrow;
    }
  }

  Future<AuthCredential> _getFacebookCredential() async {
    await FacebookAuth.instance.logOut();
    await _auth.signOut();

    final LoginResult result = await FacebookAuth.instance.login(
        loginTracking: LoginTracking.enabled);

    if (result.status == LoginStatus.success && result.accessToken != null) {
      return FacebookAuthProvider.credential(result.accessToken!.tokenString);
    } else {
      throw FirebaseAuthException(
        code: 'FACEBOOK_LOGIN_FAILED',
        message: result.message ?? 'Facebook login failed',
      );
    }
  }

  /// 🔹 Apple Sign-In
  Future<UserCredential> signInWithApple() async {
    try {
      final credential = await _getAppleCredential();
      return await _auth.signInWithCredential(credential);
    } catch (e) {
      logger.fine('Apple sign-in error: $e');
      rethrow;
    }
  }

  Future<AuthCredential> _getAppleCredential() async {
    await _auth.signOut();

    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );
    return OAuthProvider("apple.com").credential(
      idToken: appleCredential.identityToken,
      accessToken: appleCredential.authorizationCode,
    );
  }

  /// 🔸 Sign out from all providers
  Future<void> signOut() async {
    try {
      await GoogleSignIn.instance.signOut();
      await FacebookAuth.instance.logOut();
      await _auth.signOut();
    } catch (e) {
      logger.fine('Sign out error: $e');
      rethrow;
    }
  }

  /// 🔸 Current Firebase user
  User? get user => _auth.currentUser;
}
