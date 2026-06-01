/// API endpoint constants
class ApiConstants {
  // Base URLs
  static const String reqresBaseUrl = 'https://reqres.in/api';
  
  // Reqres endpoints
  static const String login = '$reqresBaseUrl/login';
  static const String register = '$reqresBaseUrl/register';
  static const String getUsers = '$reqresBaseUrl/users';
  
  // Timeouts (in seconds)
  static const int connectTimeout = 10;
  static const int receiveTimeout = 10;
  
  // Headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
  };
}
