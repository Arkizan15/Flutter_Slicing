import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/auth_response.dart';

class ApiService {
  static const String baseUrl = 'https://reqres.in/api';

  // Helper method to get headers for Reqres API
  static Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
    };
  }

  // GET request - Get list of users
  static Future<List<dynamic>> getUsers({int page = 1})
   async {
    final response = await http.get(
      Uri.parse('$baseUrl/users?page=$page'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'];
    } else {
      throw Exception('Failed to load users');
    }
  }

  // GET request - Get single user by ID
  static Future<Map<String, dynamic>> getUser(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/users/$id'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'];
    } else {
      throw Exception('Failed to load user');
    }
  }

  // POST request - Create user
  static Future<Map<String, dynamic>> createUser(
      Map<String, dynamic> userData) async {
    final response = await http.post(
      Uri.parse('$baseUrl/users'),
      headers: _getHeaders(),
      body: json.encode(userData),
    );

    if (response.statusCode == 201) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to create user');
    }
  }

  // PUT request - Update user
  static Future<Map<String, dynamic>> updateUser(
      int id, Map<String, dynamic> userData) async {
    final response = await http.put(
      Uri.parse('$baseUrl/users/$id'),
      headers: _getHeaders(),
      body: json.encode(userData),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to update user');
    }
  }

  // DELETE request - Delete user
  static Future<bool> deleteUser(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/users/$id'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 204) {
      return true;
    } else {
      throw Exception('Failed to delete user');
    }
  }

  // POST request - Login
  static Future<AuthResponse> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: _getHeaders(),
      body: json.encode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      return AuthResponse.fromJson(json.decode(response.body));
    } else {
      final errorData = json.decode(response.body);
      return AuthResponse(error: errorData['error'] ?? 'Failed to login');
    }
  }

  // POST request - Register
  static Future<AuthResponse> register(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: _getHeaders(),
      body: json.encode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      return AuthResponse.fromJson(json.decode(response.body));
    } else {
      final errorData = json.decode(response.body);
      return AuthResponse(error: errorData['error'] ?? 'Failed to register');
    }
  }
}
