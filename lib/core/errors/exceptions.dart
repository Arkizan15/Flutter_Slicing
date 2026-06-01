/// Exception thrown when authentication fails
class AuthException implements Exception {
  final String message;
  final String? code;

  AuthException(this.message, {this.code});

  @override
  String toString() => 'AuthException: $message (code: $code)';
}

/// Exception thrown when network request fails
class NetworkException implements Exception {
  final String message;

  NetworkException(this.message);

  @override
  String toString() => 'NetworkException: $message';
}

/// Exception thrown when Firebase operation fails
class FirebaseException implements Exception {
  final String message;
  final String? code;

  FirebaseException(this.message, {this.code});

  @override
  String toString() => 'FirebaseException: $message (code: $code)';
}

/// Exception thrown when data is not found
class DataNotFoundException implements Exception {
  final String message;

  DataNotFoundException(this.message);

  @override
  String toString() => 'DataNotFoundException: $message';
}
