import 'package:flutter/material.dart';
import '../../home_page.dart';
import 'forgot_password_page.dart';

class AuthPage extends StatefulWidget {
  final bool isLogin;
  const AuthPage({super.key, this.isLogin = true});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  late bool isLogin;
  bool _obscurePassword = true; // State untuk menyembunyikan/menampilkan password

  // Controller untuk mengambil data input username dan password
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isLogin = widget.isLogin;
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Image.asset('assets/icon_pajak.png', height: 100),
              const SizedBox(height: 40),
              
              // Tab Toggle Masuk / Daftar
              Row(
                children: [
                  _buildTab("Masuk", isLogin, () => setState(() => isLogin = true)),
                  _buildTab("Daftar", !isLogin, () => setState(() => isLogin = false)),
                ],
              ),
              const SizedBox(height: 30),
              
              // Form Input (Hanya Username & Password)
              _buildAuthForm(),
              
              const SizedBox(height: 25),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text("Atau Masuk Dengan", style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ),
                  Expanded(child: Divider())
                ],
              ),
              const SizedBox(height: 20),
              
              // Tombol Sosial Media
              Row(
                children: [
                  Expanded(child: _buildSocialBtn("Google", Icons.g_mobiledata)),
                  const SizedBox(width: 15),
                  Expanded(child: _buildSocialBtn("Apple", Icons.apple)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String text, bool isActive, VoidCallback onTap) => Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF5465FF) : Colors.transparent, 
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            text, 
            style: TextStyle(
              color: isActive ? Colors.white : Colors.grey, 
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    ),
  );

  // Form bersama untuk Login dan Register
  Widget _buildAuthForm() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Input Username
      const Text("Username", style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      TextField(
        controller: _usernameController,
        decoration: InputDecoration(
          hintText: "Masukkan username kamu",
          prefixIcon: const Icon(Icons.person_outline, color: Color(0xFF5465FF)),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
      const SizedBox(height: 20),

      // Input Password + Visibility Toggle
      const Text("Password", style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      TextField(
        controller: _passwordController,
        obscureText: _obscurePassword, 
        obscuringCharacter: '*', 
        decoration: InputDecoration(
          hintText: "Masukkan password",
          prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF5465FF)),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              color: Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
          ),
        ),
      ),
      
      // Tombol Lupa Password hanya muncul di tab "Masuk"
      if (isLogin) ...[
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ForgotPasswordPage()),
              );
            },
            child: const Text(
              "Lupa Password?",
              style: TextStyle(color: Color(0xFF5465FF), fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ] else ...[
        const SizedBox(height: 25),
      ],

      // Tombol dinamis menyesuaikan tab state
      _btn(isLogin ? "Masuk" : "Daftar Sekarang"),
    ],
  );

  Widget _btn(String text) => SizedBox(
    width: double.infinity, 
    height: 50, 
    child: ElevatedButton(
      onPressed: () {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomePage()));
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF5465FF), 
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 0,
      ),
      child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
    ),
  );

  Widget _buildSocialBtn(String label, IconData icon) => OutlinedButton.icon(
    onPressed: () {}, 
    icon: Icon(icon, color: Colors.black, size: 24), 
    label: Text(label, style: const TextStyle(color: Colors.black)),
    style: OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 12), 
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      side: BorderSide(color: Colors.grey.shade300),
    ),
  );
}