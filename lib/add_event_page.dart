import 'package:flutter/material.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final _formKey = GlobalKey<FormState>();

  final namaKlien = TextEditingController();
  final namaEvent = TextEditingController();
  final lokasi = TextEditingController();
  final total = TextEditingController();
  final dp = TextEditingController();

  DateTime? tanggal;

  int sisa = 0;

  void hitungSisa() {
    int t = int.tryParse(total.text) ?? 0;
    int d = int.tryParse(dp.text) ?? 0;

    setState(() {
      sisa = t - d;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Event")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: namaKlien,
                decoration: const InputDecoration(labelText: "Nama Klien"),
              ),

              TextFormField(
                controller: namaEvent,
                decoration: const InputDecoration(labelText: "Nama Event"),
              ),

              const SizedBox(height: 10),

              // Date Picker
              ListTile(
                title: Text(tanggal == null ? "Pilih Tanggal" : tanggal.toString()),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                    initialDate: DateTime.now(),
                  );

                  if (picked != null) {
                    setState(() {
                      tanggal = picked;
                    });
                  }
                },
              ),

              TextFormField(
                controller: lokasi,
                decoration: const InputDecoration(labelText: "Lokasi"),
              ),

              TextFormField(
                controller: total,
                decoration: const InputDecoration(labelText: "Total Harga"),
                keyboardType: TextInputType.number,
                onChanged: (_) => hitungSisa(),
              ),

              TextFormField(
                controller: dp,
                decoration: const InputDecoration(labelText: "DP"),
                keyboardType: TextInputType.number,
                onChanged: (_) => hitungSisa(),
              ),

              const SizedBox(height: 10),

              Text("Sisa: Rp $sisa", style: const TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // TODO: simpan ke Firebase
                  }
                },
                child: const Text("Simpan Event"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
