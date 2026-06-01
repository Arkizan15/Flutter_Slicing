import 'package:flutter/material.dart';
import 'home_page.dart';
import 'services/auth_service.dart';

// A stateless widget for the Sign-In screen
class SignInScreen extends StatelessWidget {
  // Instance of AuthService to handle authentication
  final AuthService _authService = AuthService();

  SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Mengubah judul AppBar agar sesuai dengan aplikasi Anda sendiri
      appBar: AppBar(
        title: const Text("Sign In"), 
        backgroundColor: Colors.green, 
        foregroundColor: Colors.white, 
      ),
      // Main body of the screen
      body: Center(
        // ElevatedButton for Google Sign-In
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.green, 
          ),
          // Asynchronous function triggered on button press
          onPressed: () async {
            // Attempt to sign in with Google
            final response = await _authService.signInWithGoogle();
            // Menggunakan context.mounted karena ini adalah StatelessWidget
            if (response?.isSuccess == true && context.mounted) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
              );
            }
          },
          child: const Text("Sign in with Google"),
        ),
      ),
    );
  }
}