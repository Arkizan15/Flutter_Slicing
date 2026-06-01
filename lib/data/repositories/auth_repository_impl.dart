import '../../core/errors/exceptions.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../models/auth_response.dart';
import '../../models/user_model.dart';
import 'package:flutter_application_1/data/datasources/firebase_auth_datasource.dart';
import 'package:flutter_application_1/data/datasources/google_signin_datasource.dart';
import 'package:flutter_application_1/data/datasources/reqres_auth_datasource.dart';

/// Implementasi repository authentication yang menggabungkan Firebase, Reqres, dan Google Sign-In
class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource firebaseAuthDataSource;
  final ReqresAuthDataSource reqresAuthDataSource;
  final GoogleSignInDataSource googleSignInDataSource;

  AuthRepositoryImpl({
    required this.firebaseAuthDataSource,
    required this.reqresAuthDataSource,
    required this.googleSignInDataSource,
  });

  UserModel? _currentUserCache;

  @override
  Future<AuthResponse> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      // 1. Try Firebase first
      final firebaseResp = await firebaseAuthDataSource.signInWithEmailAndPassword(
        email,
        password,
      );

      if (firebaseResp.isSuccess) {
        // 2. Sync dengan Reqres di background (optional) secara aman
        try {
          await reqresAuthDataSource.login(email, password);
        } catch (_) {}
        return firebaseResp;
      }
    } on AuthException {
      // Firebase failed, fallback to Reqres
    } catch (e) {
      // Unexpected error, fallback to Reqres
    }

    // 3. Fallback ke Reqres
    return await reqresAuthDataSource.login(email, password);
  }

  @override
  Future<AuthResponse> signUpWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      // 1. Try Firebase first
      final firebaseResp = await firebaseAuthDataSource.signUpWithEmailAndPassword(
        email,
        password,
      );

      if (firebaseResp.isSuccess) {
        // 2. Sync dengan Reqres di background (optional) secara aman
        try {
          await reqresAuthDataSource.register(email, password);
        } catch (_) {}
        return firebaseResp;
      }
    } on AuthException {
      // Firebase failed, fallback to Reqres
    } catch (e) {
      // Unexpected error, fallback to Reqres
    }

    // 3. Fallback ke Reqres
    return await reqresAuthDataSource.register(email, password);
  }

  @override
  Future<AuthResponse?> signInWithGoogle() async {
    try {
      final googleResp = await googleSignInDataSource.signIn();
      if (googleResp == null) return null;

      // Jika berhasil, simpan user ke Firebase jika tersedia
      if (firebaseAuthDataSource.currentUser != null && googleResp.isSuccess) {
        try {
          await firebaseAuthDataSource.saveUserToFirestore(
            uid: firebaseAuthDataSource.currentUser!.uid,
            email: firebaseAuthDataSource.currentUser!.email ?? '',
            username: firebaseAuthDataSource.currentUser!.displayName ?? 'user',
          );
        } catch (e) {
          // Silent catch, tetap return response
        }
      }

      return googleResp;
    } catch (e) {
      throw AuthException('Google Sign-In failed: $e');
    }
  }

  @override
  Future<AuthResponse> resetPassword(String email) async {
    return await firebaseAuthDataSource.resetPassword(email);
  }

  @override
  Future<void> signOut() async {
    try {
      await firebaseAuthDataSource.signOut();
      await googleSignInDataSource.signOut();
      _currentUserCache = null;
    } catch (e) {
      throw AuthException('Sign out failed: $e');
    }
  }

  @override
  UserModel? get currentUser => _currentUserCache;

  @override
  Future<UserModel?> getCurrentUserModel() async {
    try {
      if (firebaseAuthDataSource.currentUser != null) {
        final userModel = await firebaseAuthDataSource.getUserFromFirestore(
          firebaseAuthDataSource.currentUser!.uid,
        );
        _currentUserCache = userModel;
        return userModel;
      }
    } catch (e) {
      // Silent catch, return null
    }
    return null;
  }

  @override
  Stream<UserModel?> get authStateChanges {
    return firebaseAuthDataSource.authStateChanges.asyncMap((firebaseUser) async {
      if (firebaseUser != null) {
        try {
          final userModel = await firebaseAuthDataSource.getUserFromFirestore(
            firebaseUser.uid,
          );
          _currentUserCache = userModel;
          return userModel;
        } catch (e) {
          return null;
        }
      }
      _currentUserCache = null;
      return null;
    });
  }
}