import 'package:dekorin_app/controllers/event_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';

class DetailEventPage extends StatelessWidget {
  final Map<String, dynamic> event;

  const DetailEventPage({super.key, required this.event});

  String formatRupiah(int number) {
    final format = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    return format.format(number);
  }

  @override
  Widget build(BuildContext context) {
    Get.put(EventController());
    final int total = event['total'];
    final int dp = event['dp'];
    final int sisa = total - dp;

    final bool lunas = sisa <= 0;

    return Scaffold(
      appBar: AppBar(title: const Text("Detail Event")),
      body: GetBuilder<EventController>(
        builder: (eventController) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // 🔹 Info Event
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    children: [
                      Text(event['namaEvent'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text(event['tanggal']),
                      Text(event['lokasi']),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 🔹 Keuangan
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
                  ),
                  child: Column(
                    children: [
                      _row("Total", formatRupiah(total)),
                      _row("DP", formatRupiah(dp)),
                      _row("Sisa", formatRupiah(sisa)),

                      const SizedBox(height: 10),

                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: lunas ? Colors.green.shade100 : Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(lunas ? "Lunas" : "DP", style: TextStyle(color: lunas ? Colors.green : Colors.orange)),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 🔹 Button
                GestureDetector(
                  onTap: () async {
                    await Printing.layoutPdf(onLayout: (format) async => (await eventController.generateInvoice(event)).save());
                  },
                  child: Container(
                    color: Colors.amber,
                    child: ElevatedButton(
                      onPressed: () {
                        print("CLICKED");
                      },
                      child: const Text("Tambah Pembayaran"),
                    ),
                  ),
                ),

                ElevatedButton(
                  onPressed: () async {
                    await Printing.layoutPdf(onLayout: (format) async => (await eventController.generateInvoicePremium(event)).save());
                  },
                  child: const Text("Buat Invoice"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
