import 'package:dekorin_app/route_navigator.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;

  String filter = "Semua";

  List<Map<String, dynamic>> events = [
    {"nama": "Wedding Andi", "tanggal": DateTime(2026, 3, 20), "lokasi": "Bandung", "status": "DP"},
    {"nama": "Engagement Budi", "tanggal": DateTime(2026, 3, 22), "lokasi": "Bogor", "status": "Lunas"},
  ];

  List<Map<String, dynamic>> get filteredEvents {
    if (filter == "Hari Ini") {
      return events.where((e) {
        return isSameDay(e['tanggal'], DateTime.now());
      }).toList();
    }

    if (filter == "Minggu Ini") {
      DateTime now = DateTime.now();
      DateTime weekEnd = now.add(const Duration(days: 7));

      return events.where((e) {
        return e['tanggal'].isAfter(now) && e['tanggal'].isBefore(weekEnd);
      }).toList();
    }

    if (selectedDay != null) {
      return events.where((e) {
        return isSameDay(e['tanggal'], selectedDay);
      }).toList();
    }

    return events;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Jadwal Event")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          RouteNavigator.addEventPage(context);
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          // 📅 Calendar
          // TableCalendar(
          //   firstDay: DateTime(2020),
          //   lastDay: DateTime(2030),
          //   focusedDay: focusedDay,
          //   selectedDayPredicate: (day) => isSameDay(selectedDay, day),
          //   onDaySelected: (selected, focused) {
          //     setState(() {
          //       selectedDay = selected;
          //       focusedDay = focused;
          //       filter = "Tanggal"; // override filter
          //     });
          //   },
          // ),

          // const SizedBox(height: 10),

          // 🔘 Filter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [_filterButton("Semua"), _filterButton("Hari Ini"), _filterButton("Minggu Ini")],
          ),

          const SizedBox(height: 10),

          // 📋 List Event
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _eventItem(tanggal: "20 Mar 2026", nama: "Wedding Andi & Sari", lokasi: "Bandung", status: "DP"),
                _eventItem(tanggal: "22 Mar 2026", nama: "Wedding Rina", lokasi: "Jakarta", status: "Lunas"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _eventItem({required String tanggal, required String nama, required String lokasi, required String status}) {
    Color statusColor = status == "Lunas" ? Colors.green : Colors.orange;

    return GestureDetector(
      onTap: () {
        RouteNavigator.detailEventPage(context, {
          "id": "event_001",
          "namaEvent": "Wedding Andi & Sari",
          "namaKlien": "Andi",
          "teleponKlien": "08123456789",

          "tanggal": "2026-03-20T08:00:00",
          "lokasi": "Bandung",

          "paket": {"nama": "Paket Gold", "harga": 25000000},

          "total": 25000000,
          "dp": 10000000,
          "sisa": 15000000,

          "status": "DP",

          // "DP" | "Lunas" | "Batal"
          "pembayaran": [
            {"tanggal": "2026-03-01", "jumlah": 5000000, "metode": "Transfer"},
            {"tanggal": "2026-03-05", "jumlah": 5000000, "metode": "Cash"},
          ],

          "catatan": "Dekor outdoor, tema putih",

          "createdAt": "2026-03-01T10:00:00",
          "updatedAt": "2026-03-05T12:00:00",
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
        ),
        child: Row(
          children: [
            // tanggal
            Column(
              children: [
                Text(tanggal.split(" ")[0], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(tanggal.split(" ")[1]),
              ],
            ),

            const SizedBox(width: 16),

            // detail
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nama, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(lokasi),
                ],
              ),
            ),

            // status
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: statusColor.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
              child: Text(status, style: TextStyle(color: statusColor)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterButton(String text) {
    final isActive = filter == text;

    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: isActive ? Colors.green : Colors.grey.shade300),
      onPressed: () {
        setState(() {
          filter = text;
          selectedDay = null;
        });
      },
      child: Text(text),
    );
  }
}
