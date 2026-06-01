import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

import '../data/datasources/firebase_auth_datasource.dart';
import '../data/datasources/google_signin_datasource.dart';
import '../data/datasources/reqres_auth_datasource.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';

/// Service Locator untuk dependency injection
class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();

  factory ServiceLocator() => _instance;

  ServiceLocator._internal();

  // Lazy-load untuk dependencies
  static AuthRepository? _authRepository;

  static AuthRepository get authRepository {
    _authRepository ??= _createAuthRepository();
    return _authRepository!;
  }

  static AuthRepository _createAuthRepository() {
    // Firebase Data Sources
    final firebaseAuthDataSource = FirebaseAuthDataSourceImpl(
      firebaseAuth: FirebaseAuth.instance,
      firestore: FirebaseFirestore.instance,
    );

    // Reqres Data Source
    final reqresAuthDataSource = ReqresAuthDataSourceImpl(
      httpClient: http.Client(),
    );

    // Google Sign-In Data Source
    final googleSignInDataSource = GoogleSignInDataSourceImpl();

    // Repository
    return AuthRepositoryImpl(
      firebaseAuthDataSource: firebaseAuthDataSource,
      reqresAuthDataSource: reqresAuthDataSource,
      googleSignInDataSource: googleSignInDataSource,
    );
  }

  /// Reset untuk testing
  static void reset() {
    _authRepository = null;
  }
}
