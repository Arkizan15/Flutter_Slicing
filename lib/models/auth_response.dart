class AuthResponse {
  final String? token;
  final String? sessionToken;
  final dynamic id;
  final String? error;
  final int? expiresInMinutes;
  final Map<String, dynamic>? appUser;

  AuthResponse({
    this.token,
    this.sessionToken,
    this.id,
    this.error,
    this.expiresInMinutes,
    this.appUser,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['token'],
      sessionToken: json['session_token'],
      id: json['id'],
      error: json['error'],
      expiresInMinutes: json['expires_in_minutes'],
      appUser: json['app_user'] != null ? Map<String, dynamic>.from(json['app_user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (token != null) 'token': token,
      if (sessionToken != null) 'session_token': sessionToken,
      if (id != null) 'id': id,
      if (error != null) 'error': error,
      if (expiresInMinutes != null) 'expires_in_minutes': expiresInMinutes,
      if (appUser != null) 'app_user': appUser,
    };
  }

  bool get isSuccess => token != null || sessionToken != null || id != null;
  
  String get activeToken => sessionToken ?? token ?? '';
}