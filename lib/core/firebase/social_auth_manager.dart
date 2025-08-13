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
      final googleCred = await _getGoogleCredential();
      return await _signInWithCredential(googleCred);
    } catch (e) {
      logger.fine('Google sign-in error: $e');
      rethrow;
    }
  }

  Future<AuthCredential> _getGoogleCredential() async {
    final GoogleSignIn googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize(serverClientId: clientId);

    await googleSignIn.signOut();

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
      final facebookCred = await _getFacebookCredential();
      logger.fine(facebookCred);
      return await _signInWithCredential(facebookCred);
    } catch (e) {
      logger.fine('Facebook sign-in error: $e');
      rethrow;
    }
  }

  Future<AuthCredential> _getFacebookCredential() async {
    await FacebookAuth.instance.logOut();

    final LoginResult result = await FacebookAuth.instance.login(
      loginTracking: LoginTracking.enabled,
    );

    if (result.status == LoginStatus.success && result.accessToken != null) {
      return FacebookAuthProvider.credential(
        result.accessToken!.tokenString,
      );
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
      final appleCred = await _getAppleCredential();
      return await _signInWithCredential(appleCred);
    } catch (e) {
      logger.fine('Apple sign-in error: $e');
      rethrow;
    }
  }

  Future<AuthCredential> _getAppleCredential() async {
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

  /// Main entry point for handling provider sign-in + linking
  Future<UserCredential> _signInWithCredential(
    AuthCredential credential,
  ) async {
    try {
      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'account-exists-with-different-credential') {
        final email = e.email;
        if (email == null) {
          logger.fine('No email provided in account-exists error');
          throw FirebaseAuthException(
            code: 'EMAIL_NOT_FOUND',
            message: 'Could not retrieve email for sign-in. Please try again.',
          );
        }

        // Fetch existing providers for the email
        final providers = await _auth.fetchSignInMethodsForEmail(email);
        logger.fine('Providers for $email: $providers');
        if (providers.isEmpty) {
          // Handle rare case where no providers are found
          throw FirebaseAuthException(
            code: 'NO_PROVIDERS_FOUND',
            message:
                'No providers found for this email. Please contact support.',
          );
        }

        // Inform user to use the existing provider
        throw FirebaseAuthException(
          code: 'ACCOUNT_EXISTS_WITH_DIFFERENT_PROVIDER',
          message:
              'This account is already registered with ${providers.join(', ')}. Please sign in using one of those providers.',
        );
      }
      logger.fine('Sign-in error: ${e.code}, ${e.message}');
      rethrow;
    }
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
