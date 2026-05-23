import 'package:flutter/material.dart';
import 'screens/tax/layanan_keliling_page.dart';
import 'screens/tax/home_page2.dart';
import 'screens/tax/pbb_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const Color primaryBlue = Color(0xFF003466);
  static const Color cardBg = Color(0xFFF0F4FA);

  final List<Map<String, dynamic>> menuItems = const [
    {'label': 'PBB', 'icon': Icons.receipt_long},
    {'label': 'BPHTB', 'icon': Icons.home_work},
    {'label': 'Reklame', 'icon': Icons.campaign},
    {'label': 'Pajak Lainnya', 'icon': Icons.account_balance},
    //aku ingin agar ada menu button yang mengarah ke file home_page2.dart

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildMenuGrid(context),
            _buildLayananKelilingBanner(context),
            _buildInformasiPajak(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      color: primaryBlue,
      padding: const EdgeInsets.fromLTRB(20, 52, 20, 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('LaPak Bantul', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text('Pusat layanan pajak terpadu', style: TextStyle(color: Colors.white70, fontSize: 13)),
            ],
          ),
          Image.asset('assets/images/icon.png'),
        ],
      ),
    );
  }

  Widget _buildMenuGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.1,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: menuItems.map((item) => _buildMenuCard(context, item['label'], item['icon'])).toList(),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String label, IconData icon) {
    return InkWell(
      onTap: () {
        if (label == 'PBB') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PbbPage()),
          );
        } else if (label == 'Pajak Lainnya') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HomePage2()),
          );
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: primaryBlue),
            const SizedBox(height: 10),
            Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: primaryBlue)),
          ],
        ),
      ),
    );
  }

  Widget _buildLayananKelilingBanner(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
       onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const LayananKelilingPage()),
  );
},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(color: primaryBlue, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              const Icon(Icons.airport_shuttle, color: Colors.white, size: 32),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Layanan keliling', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text('Lihat jadwal layanan keliling', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInformasiPajak() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Informasi pajak', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryBlue)),
          const SizedBox(height: 12),
          Container(
            width: double.infinity, height: 160,
            decoration: BoxDecoration(color: const Color(0xFFE0E0E0), borderRadius: BorderRadius.circular(12)),
          ),
        ],
      ),
    );
  }
}
