import 'package:flutter/material.dart';
import 'layanan_keliling_page.dart';

class HomePage2 extends StatelessWidget {
  const HomePage2({super.key});

  static const Color primaryBlue = Color(0xFF0B3C66);
  static const Color cardBg = Color(0xFFF2F4F7);

  final List<Map<String, dynamic>> menuItems = const [
    {'label': 'PBB', 'icon': Icons.receipt_long},
    {'label': 'BPHTB', 'icon': Icons.description},
    {'label': 'Rekap', 'icon': Icons.event_note},
    {'label': 'Layanan Keliling', 'icon': Icons.local_shipping},
    {'label': 'Info', 'icon': Icons.info},
    {'label': 'Menu Lainnya', 'icon': Icons.grid_view}, // ke HomePage2
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTopBar(),
            _buildHeader(),
            _buildMenuGrid(context),
          ],
        ),
      ),
    );
  }

  // 🔹 TOP BAR (Beranda + avatar)
  Widget _buildTopBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Beranda',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          CircleAvatar(
            radius: 18,
            backgroundImage: AssetImage('assets/images/avatar.png'),
          ),
        ],
      ),
    );
  }

  // 🔹 HEADER BIRU
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: primaryBlue,
      ),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Stack(
        children: [
          // background circle effect
          Positioned(
            left: -40,
            top: 10,
            child: _circle(120, Colors.white.withValues(alpha: 0.08)),
          ),
          Positioned(
            left: 40,
            top: 40,
            child: _circle(80, Colors.white.withValues(alpha: 0.05)),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LaPak Bantul',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Pusat layanan pajak terpadu',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),

              // ICON KUNING (image)
              Stack(
                alignment: Alignment.center,
                children: [
                  _circle(80, Colors.white.withValues(alpha: 0.1)),
                  _circle(60, Colors.white.withValues(alpha: 0.1)),
                  Container(
                    width: 50,
                    height: 50,
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Image.asset('assets/images/icon.png'),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }

  // 🔹 GRID MENU
  Widget _buildMenuGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        itemCount: menuItems.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return _buildMenuCard(context, item['label'], item['icon']);
        },
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String label, IconData icon) {
    return InkWell(
      onTap: () {
        if (label == 'Menu Lainnya') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HomePage2()),
          );
        } else if (label == 'Layanan Keliling') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const LayananKelilingPage()),
          );
        }
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 34, color: Colors.black54),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}