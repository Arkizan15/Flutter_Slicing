import 'package:flutter/foundation.dart';

import '../core/service_locator.dart';
import '../domain/repositories/auth_repository.dart';
import '../models/auth_response.dart';
import '../models/user_model.dart';

/// Wrapper service untuk AuthRepository
/// Menyediakan interface yang sama dengan kode lama untuk backward compatibility
/// 
/// Gunakan: `final authService = AuthService();`
/// 
/// Contoh:
/// ```dart
/// final response = await authService.login('test@example.com', 'password');
/// if (response.isSuccess) {
///   // Success
/// }
/// ```
class AuthService {
  static final AuthService _instance = AuthService._internal();
  late final AuthRepository _repository;

  factory AuthService() => _instance;

  AuthService._internal() {
    _repository = ServiceLocator.authRepository;
  }

  /// Login dengan email dan password
  /// - Coba Firebase terlebih dahulu
  /// - Jika gagal, fallback ke Reqres API
  /// - Sinkronisasi ke Reqres di background (optional)
  Future<AuthResponse> login(String email, String password) async {
    return await _repository.signInWithEmailAndPassword(email, password);
  }

  /// Registrasi dengan email dan password
  /// - Coba Firebase terlebih dahulu
  /// - Jika gagal, fallback ke Reqres API
  Future<AuthResponse> register(String email, String password) async {
    return await _repository.signUpWithEmailAndPassword(email, password);
  }

  /// Google Sign-In (mobile only, returns null on web)
  /// Otomatis akan menyimpan user ke Firestore jika tersedia
  Future<AuthResponse?> signInWithGoogle() async {
    return await _repository.signInWithGoogle();
  }

  /// Reset password via Firebase
  Future<AuthResponse> resetPassword(String email) async {
    return await _repository.resetPassword(email);
  }

  /// Sign out dari semua providers (Firebase + Google)
  Future<void> signOut() async {
    await _repository.signOut();
  }

  /// Get current user model dari Firestore
  /// Priority: Firestore > Reqres API
  Future<UserModel?> getCurrentUserModel() async {
    return await _repository.getCurrentUserModel();
  }

  /// Listen to auth state changes
  /// Stream akan emit UserModel ketika user login/logout
  Stream<UserModel?> get authStateChanges => _repository.authStateChanges;

  /// Get current user model dari cache (synchronous)
  UserModel? get currentUser => _repository.currentUser;

  /// Debug info
  String get debugInfo {
    if (kDebugMode) {
      return '''
AuthService Debug Info:
- Repository: ${_repository.runtimeType}
- Current User: ${_repository.currentUser}
''';
    }
    return 'AuthService';
  }
}
