import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

import '../../core/errors/exceptions.dart' hide FirebaseException;
import '../../models/auth_response.dart';
import '../../models/user_model.dart';

/// Data source untuk Firebase Authentication
abstract class FirebaseAuthDataSource {
  Future<AuthResponse> signInWithEmailAndPassword(String email, String password);
  Future<AuthResponse> signUpWithEmailAndPassword(String email, String password);
  Future<AuthResponse> resetPassword(String email);
  Future<void> signOut();
  firebase_auth.User? get currentUser;
  Stream<firebase_auth.User?> get authStateChanges;
  Future<UserModel> getUserFromFirestore(String uid);
  Future<void> saveUserToFirestore({
    required String uid,
    required String email,
    required String username,
  });
}

/// Implementasi Firebase Auth Data Source
class FirebaseAuthDataSourceImpl implements FirebaseAuthDataSource {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  FirebaseAuthDataSourceImpl({
    firebase_auth.FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  })  : _firebaseAuth = firebaseAuth ?? firebase_auth.FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<AuthResponse> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user;
      if (user != null) {
        final token = await user.getIdToken();
        return AuthResponse(token: token, id: user.uid);
      }
      throw AuthException('Failed to sign in');
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Firebase auth error', code: e.code);
    } catch (e) {
      throw AuthException('Unexpected error: $e');
    }
  }

  @override
  Future<AuthResponse> signUpWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user;
      if (user != null) {
        await saveUserToFirestore(
          uid: user.uid,
          email: email,
          username: email.split('@')[0],
        );
        final token = await user.getIdToken();
        return AuthResponse(token: token, id: user.uid);
      }
      throw AuthException('Failed to create account');
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Firebase auth error', code: e.code);
    } catch (e) {
      throw AuthException('Unexpected error: $e');
    }
  }

  @override
  Future<AuthResponse> resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return AuthResponse(token: 'reset_email_sent');
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Failed to send reset email', code: e.code);
    } catch (e) {
      throw AuthException('Unexpected error: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Firebase auth error', code: e.code);
    } catch (e) {
      throw AuthException('Sign out failed: $e');
    }
  }

  @override
  firebase_auth.User? get currentUser => _firebaseAuth.currentUser;

  @override
  Stream<firebase_auth.User?> get authStateChanges => _firebaseAuth.authStateChanges();

  @override
  Future<void> saveUserToFirestore({
    required String uid,
    required String email,
    required String username,
  }) async {
    try {
      await _firestore.collection('users').doc(uid).set({
        'id': uid,
        'email': email,
        'username': username,
        'timestamp': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      final errorMsg = e is firebase_auth.FirebaseException 
          ? e.message ?? 'Failed to save user'
          : 'Failed to save user: $e';
      throw AuthException(errorMsg);
    }
  }

  @override
  Future<UserModel> getUserFromFirestore(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists && doc.data() != null) {
        return UserModel.fromMap(doc.data()!);
      }
      throw DataNotFoundException('User not found in Firestore');
    } catch (e) {
      throw AuthException('Failed to get user: $e');
    }
  }
}