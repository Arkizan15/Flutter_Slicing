import 'package:flutter/foundation.dart'; // Wajib diimport untuk menggunakan kIsWeb
import 'package:google_sign_in/google_sign_in.dart';

import '../../core/errors/exceptions.dart';
import '../../models/auth_response.dart';

/// Data source untuk Google Sign-In (Aman untuk Mobile & Web)
abstract class GoogleSignInDataSource {
  Future<AuthResponse?> signIn();
  Future<void> signOut();
}

/// Implementasi Google Sign-In Data Source kompatibel dengan google_sign_in v6.x.x
class GoogleSignInDataSourceImpl implements GoogleSignInDataSource {
  final GoogleSignIn? _googleSignIn;

  GoogleSignInDataSourceImpl({GoogleSignIn? googleSignIn})
      : _googleSignIn = googleSignIn ?? _createGoogleSignIn();

  static GoogleSignIn _createGoogleSignIn() {
    return kIsWeb
        ? GoogleSignIn(
            // Menggunakan Client ID Asli Anda
            clientId: '118882892496-mlfnnka3b9260m2vs5vo318mrssug5sa.apps.googleusercontent.com',
            scopes: const ['email', 'profile'],
            // Opsi standar untuk memaksa alur OAuth Web memberikan token profile lengkap
            signInOption: SignInOption.standard,
          )
        : GoogleSignIn();
  }

  @override
  Future<AuthResponse?> signIn() async {
    try {
      if (_googleSignIn == null) {
        return null;
      }

      // 1. Jalankan proses sign-in
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      // 2. Mengambil authentication object (Valid untuk Android & Web)
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      
      // Mengambil idToken, atau fallback ke accessToken jika idToken kosong di beberapa kondisi Web
      String? token = googleAuth.idToken ?? googleAuth.accessToken;

      // 3. Validasi akhir ketersediaan token
      if (token == null) {
        throw AuthException('Google authentication token not available');
      }

      return AuthResponse(
        token: token,
        id: googleUser.id,
      );
    } catch (e) {
      throw AuthException('Google Sign-In failed: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      if (_googleSignIn != null) {
        await _googleSignIn.signOut();
      }
    } catch (e) {
      throw AuthException('Google Sign-Out failed: $e');
    }
  }
}