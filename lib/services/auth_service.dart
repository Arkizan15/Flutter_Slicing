import '../models/auth_response.dart';
import '../models/user_model.dart';
import 'api_service.dart';
import 'firebase_auth_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  FirebaseAuthService? _firebaseService;
  FirebaseAuthService get _fb => _firebaseService ??= FirebaseAuthService();

  // Login: prefer Firebase, fallback to Reqres. Also attempt to sync both.
  Future<AuthResponse> login(String email, String password) async {
    try {
      final fbResp = await _fb.signInWithEmailAndPassword(email, password);
      if (fbResp.isSuccess) {
        // Sync to Reqres in background
        ApiService.login(email, password).then((_) {}, onError: (_) {});
        return fbResp;
      }
    } catch (_) {}
    return await ApiService.login(email, password);
  }

  // Register: try Firebase then Reqres to keep both in sync
  Future<AuthResponse> register(String email, String password) async {
    final fbResp = await _fb.registerWithEmailAndPassword(email, password);
    try {
      final reqResp = await ApiService.register(email, password);
      return fbResp.isSuccess ? fbResp : reqResp;
    } catch (_) {
      return fbResp;
    }
  }

  // Google Sign-In via Firebase
  Future<AuthResponse> signInWithGoogle() async {
    return await _fb.signInWithGoogle();
  }

  // Reset password via Firebase
  Future<AuthResponse> resetPassword(String email) async {
    return await _fb.resetPassword(email);
  }

  // Sign out from Firebase (and Google)
  Future<void> signOut() async {
    if (_firebaseService != null) await _firebaseService!.signOut();
  }

  // Get current user model preferring Firebase
  Future<UserModel?> getCurrentUserModel() async {
    final fbUser = _fb.currentUser;
    if (fbUser != null) {
      return await _fb.getUserFromDB(fbUser.uid);
    }
    try {
      final data = await ApiService.getUser(1);
      return UserModel.fromJson(data);
    } catch (_) {
      return null;
    }
  }

  // Expose Firebase auth state stream
  Stream<dynamic>? get authStateChanges => _fb.authStateChanges;
}
