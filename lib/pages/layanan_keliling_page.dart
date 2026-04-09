import 'package:flutter/material.dart';
import 'page4_pbb_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const LayananKelilingPage(),
      );
}

class LayananKelilingPage extends StatefulWidget {
  const LayananKelilingPage({super.key});
  @override
  State<LayananKelilingPage> createState() => _LayananKelilingPageState();
}

class _LayananKelilingPageState extends State<LayananKelilingPage> {
  static const Color primaryBlue = Color(0xFF003466);

  final List<String> _dates = ['21/01/2024', '25/01/2024', '28/01/2024'];
  int _selectedIndex = 0;

  final Map<String, List<Map<String, String>>> _jadwal = {
    '21/01/2024': [
      {'mobil': 'Mobil 01', 'jam': '08:00 - 16:00', 'lokasi': 'Mangir lor & Manager tengah, sendang'},
      {'mobil': 'Mobil 02', 'jam': '08:00 - 16:00', 'lokasi': 'Mangir lor & Manager tengah, sendang'},
    ],
    '25/01/2024': [],
    '28/01/2024': [],
  };

  @override
  Widget build(BuildContext context) {
    final selectedDate = _dates[_selectedIndex];
    final items = _jadwal[selectedDate] ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text('Layanan Keliling', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(height: 1),
          _buildDateChips(),
          if (items.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text('Hari ini, 21 Januari 2024', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
            ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('Tidak ada jadwal', style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: items.length,
                    itemBuilder: (_, i) => _buildJadwalCard(items[i]),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PbbPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryBlue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Lihat NOP', style: TextStyle(color: Colors.white, fontSize: 15)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateChips() {
    return SizedBox(
      height: 52,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _dates.length,
        itemBuilder: (_, i) {
          final selected = i == _selectedIndex;
          return GestureDetector(
            onTap: () => setState(() => _selectedIndex = i),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: selected ? primaryBlue : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: selected ? primaryBlue : Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, size: 14, color: selected ? Colors.white : Colors.grey),
                  const SizedBox(width: 6),
                  Text(_dates[i], style: TextStyle(fontSize: 13, color: selected ? Colors.white : Colors.black87, fontWeight: selected ? FontWeight.bold : FontWeight.normal)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildJadwalCard(Map<String, String> item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.grey.shade200)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(item['mobil']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: primaryBlue, borderRadius: BorderRadius.circular(6)),
                  child: Text(item['jam']!, style: const TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 15, color: Colors.grey),
                const SizedBox(width: 4),
                Expanded(child: Text(item['lokasi']!, style: const TextStyle(fontSize: 13, color: Colors.grey))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}