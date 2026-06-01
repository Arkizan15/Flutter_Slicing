/// Dokumentasi Struktur Project - LaPak Bantul
///
/// # Arsitektur Clean Code
/// 
/// Project menggunakan Clean Architecture dengan pembagian layer:
/// 
/// ## 1. Core Layer
/// - Berisi utility, constants, errors, dan service locator
/// - Path: `lib/core/`
/// - Contents:
///   - `constants/` - API constants dan config
///   - `errors/` - Custom exceptions
///   - `service_locator.dart` - Dependency injection
/// 
/// ## 2. Data Layer
/// - Berisi datasources dan repository implementation
/// - Path: `lib/data/`
/// - Contents:
///   - `datasources/` - Firebase, Reqres, Google Sign-In
///   - `repositories/` - AuthRepositoryImpl (kombinasi semua datasources)
/// 
/// ## 3. Domain Layer
/// - Berisi interfaces dan use cases
/// - Path: `lib/domain/`
/// - Contents:
///   - `repositories/` - Abstract AuthRepository interface
/// 
/// ## 4. Presentation Layer
/// - Berisi UI, screens, dan widgets
/// - Path: `lib/screens/` dan `lib/widgets/`
/// 
/// ## Models Layer
/// - Berisi data models
/// - Path: `lib/models/`
/// - Contents:
///   - `auth_response.dart` - API response model
///   - `user_model.dart` - User model
/// 
/// # Strategi Autentikasi
/// 
/// ## 1. Email/Password Authentication
/// 1. Coba Firebase Email/Password terlebih dahulu
/// 2. Jika gagal, fallback ke Reqres API
/// 3. Sinkronisasi ke Reqres di background (optional)
/// 
/// ## 2. Google Sign-In (Mobile Only)
/// - Hanya tersedia di Android dan iOS
/// - Otomatis null di platform web
/// - Simpan user ke Firebase Firestore jika available
/// 
/// ## 3. API Integration
/// - Reqres.in untuk mock backend
/// - Firebase untuk production auth
/// - Cloud Firestore untuk user data storage
/// 
/// # Alur Flow Authentication
/// 
/// ```
/// UI Layer
///   ↓
/// AuthService (wrapper)
///   ↓
/// AuthRepository (domain interface)
///   ↓
/// AuthRepositoryImpl (implementation)
///   ↓
/// Data Sources (Firebase | Reqres | Google)
///   ↓
/// External Services
/// ```
/// 
/// # Usage Example
/// 
/// ```dart
/// // Get repository
/// final authRepository = ServiceLocator.authRepository;
/// 
/// // Sign in dengan email/password
/// final response = await authRepository.signInWithEmailAndPassword(
///   'test@example.com',
///   'password123',
/// );
/// 
/// if (response.isSuccess) {
///   // Login berhasil
///   final user = await authRepository.getCurrentUserModel();
/// } else {
///   // Handle error
///   print(response.error);
/// }
/// 
/// // Google Sign-In
/// final googleResp = await authRepository.signInWithGoogle();
/// 
/// // Listen auth state changes
/// authRepository.authStateChanges.listen((user) {
///   print('Auth state changed: $user');
/// });
/// 
/// // Sign out
/// await authRepository.signOut();
/// ```
/// 
/// # Error Handling
/// 
/// Gunakan try-catch dengan exception types:
/// - `AuthException` - Authentication failure
/// - `NetworkException` - Network/API failure
/// - `FirebaseException` - Firebase operation failure
/// - `DataNotFoundException` - Data not found
/// 
/// # Future Improvements
/// - [ ] Add Provider untuk state management
/// - [ ] Implement use cases di domain layer
/// - [ ] Add unit tests
/// - [ ] Add integration tests
/// - [ ] Implement token refresh logic
/// - [ ] Add biometric authentication
/// - [ ] Add two-factor authentication support
///

// Dokumentasi file ini bisa diakses dari mana saja di project sebagai referensi
