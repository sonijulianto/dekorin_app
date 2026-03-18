import 'package:dekorin_app/route_navigator.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dekorin"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            const Text("Halo, Soni 👋", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            const SizedBox(height: 16),

            // Summary Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: const [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Event: 5"), Text("Masuk: 25jt"), Text("Keluar: 10jt")]),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Menu Grid
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                GestureDetector(onTap: () => RouteNavigator.schedulePage(context), child: _menuItem(Icons.calendar_today, "Jadwal")),
                _menuItem(Icons.receipt, "Invoice"),
                _menuItem(Icons.account_balance_wallet, "Keuangan"),
                _menuItem(Icons.people, "Klien"),
              ],
            ),

            const SizedBox(height: 20),

            // Upcoming Events
            const Text("Event Terdekat", style: TextStyle(fontWeight: FontWeight.bold)),

            ListTile(leading: const Icon(Icons.event), title: const Text("Wedding Andi & Sari"), subtitle: const Text("20 Maret 2026")),

            ListTile(leading: const Icon(Icons.event), title: const Text("Engagement Budi"), subtitle: const Text("25 Maret 2026")),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(blurRadius: 5, color: Colors.grey.shade300)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 30, color: Colors.green),
          const SizedBox(height: 8),
          Text(title),
        ],
      ),
    );
  }
}
