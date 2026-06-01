/// # Migration Guide - Dari Old Structure ke New Architecture
///
/// ## File-File yang Sudah Dihapus/Diganti
/// 
/// 1. ❌ `lib/signInWithGoogle.dart` (DEPRECATED)
///    ✅ Diganti dengan datasources terpisah:
///    - `lib/data/datasources/firebase_auth_datasource.dart`
///    - `lib/data/datasources/google_signin_datasource.dart`
///    - `lib/data/datasources/reqres_auth_datasource.dart`
/// 
/// 2. ❌ `lib/services/firebase_auth_service.dart` (DELETED)
///    ✅ Diganti dengan Firebase datasource di data layer
/// 
/// ## File-File yang Tetap Ada (Kompatibel)
/// 
/// 1. ✅ `lib/services/auth_service.dart`
///    - Sudah di-update menjadi wrapper untuk repository
///    - Backward compatible dengan kode lama
///    - Gunakan seperti sebelumnya
/// 
/// 2. ✅ `lib/services/api_service.dart`
///    - Constants sudah dipindahkan ke `lib/core/constants/api_constants.dart`
///    - Tapi file ini masih ada untuk backward compatibility
/// 
/// ## Perubahan API
/// 
/// ### Sebelumnya (Old Structure)
/// ```dart
/// // Old way
/// final authService = AuthService();
/// final response = await authService.login(email, password);
/// ```
/// 
/// ### Sekarang (New Structure)
/// ```dart
/// // New way - SAMA, masih bisa menggunakan AuthService wrapper
/// final authService = AuthService();
/// final response = await authService.login(email, password);
/// 
/// // Atau menggunakan repository langsung
/// final authRepository = ServiceLocator.authRepository;
/// final response = await authRepository.signInWithEmailAndPassword(email, password);
/// ```
/// 
/// ## Struktur Folder Baru
/// 
/// ```
/// lib/
/// ├── core/                           # Core layer
/// │   ├── constants/
/// │   │   └── api_constants.dart     # API constants
/// │   ├── errors/
/// │   │   └── exceptions.dart        # Custom exceptions
/// │   └── service_locator.dart       # DI setup
/// ├── data/                           # Data layer
/// │   ├── datasources/
/// │   │   ├── firebase_auth_datasource.dart
/// │   │   ├── google_signin_datasource.dart
/// │   │   └── reqres_auth_datasource.dart
/// │   └── repositories/
/// │       └── auth_repository_impl.dart
/// ├── domain/                         # Domain layer
/// │   └── repositories/
/// │       └── auth_repository.dart   # Abstract interface
/// ├── models/                         # Data models
/// │   ├── auth_response.dart
/// │   └── user_model.dart
/// ├── screens/                        # UI Presentation
/// ├── widgets/
/// ├── services/                       # Legacy services (wrapper only)
/// │   ├── auth_service.dart          # Wrapper untuk AuthRepository
/// │   └── api_service.dart           # Legacy, still here for compatibility
/// ├── signInWithGoogle.dart          # DEPRECATED (bisa dihapus)
/// └── ...
/// ```
/// 
/// ## Benefits dari Struktur Baru
/// 
/// 1. **Separation of Concerns**
///    - Clear layer separation: Core, Data, Domain, Presentation
/// 
/// 2. **Testability**
///    - Mudah untuk mock datasources dan repositories
///    - Unit testing lebih sederhana
/// 
/// 3. **Maintainability**
///    - Kode lebih terstruktur dan mudah dicari
///    - Dependency injection membuat dependencies jelas
/// 
/// 4. **Scalability**
///    - Mudah menambah datasource/auth provider baru
///    - Mudah menambah use cases di domain layer
/// 
/// 5. **Flexibility**
///    - Bisa mengganti Firebase dengan provider lain
///    - Bisa mengganti Reqres dengan real backend
/// 
/// ## Next Steps
/// 
/// 1. Remove `lib/signInWithGoogle.dart` (optional, bisa di-keep untuk reference)
/// 2. Update imports di screens jika diperlukan (usually tidak perlu, auth_service.dart wrapper compatibility)
/// 3. Add Provider package untuk state management
/// 4. Implement use cases di domain layer
/// 5. Add unit tests untuk datasources dan repositories
///
