import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'firebase_options.dart';

// Ganti bagian import di bawah ini dengan lokasi asli splash_screen.dart Anda.
// Jika file berada langsung di folder lib, kodenya cukup: import 'splash_screen.dart';
// Jika berada di folder lib/splash_screen.dart, gunakan kode di bawah ini:
import 'screens/welcome/splash_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Memuat file .env
  await dotenv.load(fileName: '.env');
  
  // Inisialisasi Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: dotenv.get('APP_NAME'),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF003566)),
        useMaterial3: true,
      ),
      home: const SplashScreen(), // Sekarang class ini akan dikenali dengan benar
    );
  }
}