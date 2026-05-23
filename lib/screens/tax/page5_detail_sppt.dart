import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DetailSpptPage(),
    );
  }
}

class DetailSpptPage extends StatelessWidget {
  const DetailSpptPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.black, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'No. NOP 378429749820294337',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 6),
            const Text(
              'AHMAD NABIL BAHROIN\nROGER SUMATRA',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Alamat Lengkap WP : Kab Bantul, Kec. Sewon, DS. Ngireng-ireng, RT01/RW01',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            _buildRow('Lokasi', 'DS. Ngireng-ireng, RT01/RW01', bold: true),
            _buildRow('Status', null, statusWidget: _buildStatusChip()),
            _buildRow('Denda', 'Rp. 0', bold: true),
            _buildRow('NJOP Bumi', 'Rp. 300,000', bold: true),
            _buildRow('NJOP Bangunan', 'Rp. 0', bold: true),
            _buildRow('Luas Bumi', '227m', bold: true),
            _buildRow('Luas Bangunan', '', bold: true),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String? value, {bool bold = false, Widget? statusWidget}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 1, color: Color(0xFFEEEEEE)),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
              const SizedBox(height: 4),
              statusWidget ??
                  Text(
                    value ?? '',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
                      color: Colors.black,
                    ),
                  ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF2ECC71),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Sudah Lunas',
        style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }
}
