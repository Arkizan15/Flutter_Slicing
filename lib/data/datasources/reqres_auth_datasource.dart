import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../../core/errors/exceptions.dart';
import '../../models/auth_response.dart';

/// Data source untuk Reqres API Authentication
abstract class ReqresAuthDataSource {
  Future<AuthResponse> login(String email, String password);
  Future<AuthResponse> register(String email, String password);
}

/// Implementasi Reqres Auth Data Source
class ReqresAuthDataSourceImpl implements ReqresAuthDataSource {
  final http.Client httpClient;

  ReqresAuthDataSourceImpl({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  @override
  Future<AuthResponse> login(String email, String password) async {
    try {
      final response = await httpClient.post(
        Uri.parse(ApiConstants.login),
        headers: ApiConstants.defaultHeaders,
        body: json.encode({
          'email': email,
          'password': password,
        }),
      ).timeout(
        const Duration(seconds: ApiConstants.receiveTimeout),
        onTimeout: () => throw NetworkException('Request timeout'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return AuthResponse.fromJson(data);
      } else {
        final errorData = json.decode(response.body);
        throw AuthException(
          errorData['error'] ?? 'Login failed',
          code: response.statusCode.toString(),
        );
      }
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to login: $e');
    }
  }

  @override
  Future<AuthResponse> register(String email, String password) async {
    try {
      final response = await httpClient.post(
        Uri.parse(ApiConstants.register),
        headers: ApiConstants.defaultHeaders,
        body: json.encode({
          'email': email,
          'password': password,
        }),
      ).timeout(
        const Duration(seconds: ApiConstants.receiveTimeout),
        onTimeout: () => throw NetworkException('Request timeout'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return AuthResponse.fromJson(data);
      } else {
        final errorData = json.decode(response.body);
        throw AuthException(
          errorData['error'] ?? 'Registration failed',
          code: response.statusCode.toString(),
        );
      }
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to register: $e');
    }
  }
}
