import '../../models/auth_response.dart';
import '../../models/user_model.dart';

/// Abstract repository untuk authentication
/// Mendefinisikan interface yang akan diimplementasikan oleh berbagai auth provider
abstract class AuthRepository {
  /// Login dengan email dan password
  Future<AuthResponse> signInWithEmailAndPassword(
    String email,
    String password,
  );

  /// Registrasi dengan email dan password
  Future<AuthResponse> signUpWithEmailAndPassword(
    String email,
    String password,
  );

  /// Google Sign-In (mobile only, returns null on web)
  Future<AuthResponse?> signInWithGoogle();

  /// Reset password
  Future<AuthResponse> resetPassword(String email);

  /// Sign out
  Future<void> signOut();

  /// Get current user
  UserModel? get currentUser;

  /// Get current user model from database
  Future<UserModel?> getCurrentUserModel();

  /// Stream of auth state changes
  Stream<UserModel?> get authStateChanges;
}
