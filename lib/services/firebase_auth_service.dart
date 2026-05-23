import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/auth_response.dart';
import '../models/user_model.dart';

class FirebaseAuthService {
  FirebaseAuth get _auth => FirebaseAuth.instance;
  GoogleSignIn get _googleSignIn => GoogleSignIn.instance;
  bool _googleSignInInitialized = false;
  CollectionReference get _userRef => FirebaseFirestore.instance.collection('users');

  // Mendapatkan data user Firebase saat ini
  User? get currentUser => _auth.currentUser;

  // Stream perubahan state autentikasi
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Helper internal untuk menambahkan user ke Firestore DB (Referensi berkas lama)
  Future<void> _addUserToDB({
    required String uid,
    required String email,
    required String username,
  }) async {
    final userModel = UserModel(
      id: uid,
      email: email,
      username: username,
      timestamp: DateTime.now(),
    );
    await _userRef.doc(uid).set(userModel.toMap());
  }

  // Login via Email & Password
  Future<AuthResponse> signInWithEmailAndPassword(String email, String password) async {
    try {
      final UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      final user = userCredential.user;
      if (user != null) {
        final idToken = await user.getIdToken();
        return AuthResponse(
          token: idToken,
          id: user.uid,
          error: null,
        );
      }
      return AuthResponse(error: 'Failed to sign in');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return AuthResponse(error: "No user found for that email.");
      } else if (e.code == 'wrong-password') {
        return AuthResponse(error: "Wrong password provided for that user.");
      }
      return AuthResponse(error: e.message ?? 'Authentication failed');
    } catch (e) {
      return AuthResponse(error: 'An error occurred: $e');
    }
  }

  // Registrasi via Email & Password (Otomatis mengekstrak username untuk Firestore)
  Future<AuthResponse> registerWithEmailAndPassword(String email, String password) async {
    try {
      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      final user = userCredential.user;
      if (user != null) {
        // Ekstraksi string sebelum karakter '@' sebagai username default
        String generatedUsername = email.contains('@') ? email.split('@')[0] : 'user_${user.uid.substring(0, 5)}';
        
        // Simpan data user langsung ke database Firestore
        await _addUserToDB(
          uid: user.uid,
          email: email,
          username: generatedUsername,
        );

        final idToken = await user.getIdToken();
        return AuthResponse(
          token: idToken,
          id: user.uid,
          error: null,
        );
      }
      return AuthResponse(error: 'Failed to register');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return AuthResponse(error: "The password provided is too weak.");
      } else if (e.code == 'email-already-in-use') {
        return AuthResponse(error: "The account already exists for that email.");
      }
      return AuthResponse(error: e.message ?? 'Registration failed');
    } catch (e) {
      return AuthResponse(error: 'An error occurred: $e');
    }
  }

  // Login menggunakan Google Sign-In
  // Login menggunakan Google Sign-In (Paling Update & Aman dari Error)
  Future<AuthResponse> signInWithGoogle() async {
    try {
      if (!_googleSignInInitialized) {
        await _googleSignIn.initialize();
        _googleSignInInitialized = true;
      }

      // 1. Memulai proses sign in ke Google
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      // 2. Mendapatkan detail autentikasi dari request login
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      if (googleAuth.idToken == null) {
        return AuthResponse(error: 'Google authentication token tidak tersedia');
      }

      // 3. Membuat kredensial baru untuk Firebase
      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // 4. Masuk ke Firebase menggunakan kredensial Google
      final UserCredential userCredential = await _auth.signInWithCredential(credential);
      final User? user = userCredential.user;
      
      if (user != null) {
        // Validasi database Firestore jika akun belum terdaftar
        final doc = await _userRef.doc(user.uid).get();
        if (!doc.exists) {
          String generatedUsername = user.email != null && user.email!.contains('@') 
              ? user.email!.split('@')[0] 
              : 'user_${user.uid.substring(0, 5)}';
          await _addUserToDB(
            uid: user.uid,
            email: user.email ?? '',
            username: generatedUsername,
          );
        }

        final idToken = await user.getIdToken();
        return AuthResponse(
          token: idToken,
          id: user.uid,
        );
      }
      return AuthResponse(error: 'Failed to sign in with Google');
    } on FirebaseAuthException catch (e) {
      return AuthResponse(error: e.message ?? 'Google sign in failed');
    } catch (e) {
      return AuthResponse(error: 'An error occurred: $e');
    }
  }
  // Mengambil profile user dari Firestore database
  Future<UserModel> getUserFromDB(String uid) async {
    final DocumentSnapshot doc = await _userRef.doc(uid).get();
    if (doc.exists && doc.data() != null) {
      return UserModel.fromMap(doc.data() as Map<String, dynamic>);
    } else {
      throw Exception("User data not found in Firestore");
    }
  }

  // Log out dari Firebase & Google
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  // Reset Password via Email
  Future<AuthResponse> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return AuthResponse(token: 'reset_email_sent');
    } on FirebaseAuthException catch (e) {
      return AuthResponse(error: e.message ?? 'Failed to send reset email');
    } catch (e) {
      return AuthResponse(error: 'An error occurred: $e');
    }
  }
}