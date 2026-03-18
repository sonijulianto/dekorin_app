import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';

class EventController extends GetxController {
  Future<pw.Document> generateInvoice(Map event) async {
    PdfColor.fromHex("#C9A14A");
    final pdf = pw.Document();

    String formatRupiah(int number) {
      final format = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
      return format.format(number);
    }

    final total = event['total'];
    final dp = event['dp'];
    final sisa = event['sisa'];

    pdf.addPage(
      pw.Page(
        margin: const pw.EdgeInsets.all(32),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // 🔹 Header
              pw.Text(
                "DEKORIN",
                style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold, color: PdfColors.green),
              ),

              pw.SizedBox(height: 10),

              pw.Text("INVOICE", style: pw.TextStyle(fontSize: 18, letterSpacing: 2)),

              pw.Divider(),

              pw.SizedBox(height: 10),

              // 🔹 Info Klien
              pw.Text("Nama Klien: ${event['namaKlien']}"),
              pw.Text("Event: ${event['namaEvent']}"),
              pw.Text("Lokasi: ${event['lokasi']}"),

              pw.SizedBox(height: 20),

              pw.Divider(),

              pw.SizedBox(height: 10),

              // 🔹 Detail Harga
              _row("Total", formatRupiah(total)),
              _row("DP", formatRupiah(dp)),
              _row("Sisa", formatRupiah(sisa)),

              pw.SizedBox(height: 20),

              pw.Divider(),

              pw.SizedBox(height: 20),

              // 🔹 Footer
              pw.Text("Terima kasih atas kepercayaan Anda 🙏", style: const pw.TextStyle(fontSize: 12)),
            ],
          );
        },
      ),
    );

    return pdf;
  }

  Future<pw.Document> generateInvoicePremium(Map event) async {
    final pdf = pw.Document();

    final gold = PdfColor.fromHex("#C9A14A");

    String rupiah(int n) {
      final f = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
      return f.format(n);
    }

    pdf.addPage(
      pw.Page(
        margin: const pw.EdgeInsets.all(32),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // 🔥 HEADER
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    "DEKORIN",
                    style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold, color: gold),
                  ),
                  pw.Text("INVOICE", style: pw.TextStyle(fontSize: 18, letterSpacing: 2)),
                ],
              ),

              pw.SizedBox(height: 10),

              pw.Container(height: 2, width: 50, color: gold),

              pw.SizedBox(height: 20),

              // 🔹 CLIENT
              pw.Text("Bill To", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.Text(event['namaKlien']),

              pw.SizedBox(height: 20),

              // 🔹 EVENT INFO
              pw.Text("Event", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.Text(event['namaEvent']),
              pw.Text(event['lokasi']),

              pw.SizedBox(height: 20),

              pw.Divider(),

              pw.SizedBox(height: 10),

              // 🔹 TABLE HEADER
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text("Deskripsi", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                  pw.Text("Harga", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                ],
              ),

              pw.SizedBox(height: 10),

              // 🔹 ITEM
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [pw.Text(event['paket']?['nama'] ?? "Paket Dekorasi"), pw.Text(rupiah(event['total']))],
              ),

              pw.SizedBox(height: 20),

              pw.Divider(),

              pw.SizedBox(height: 10),

              // 🔹 TOTAL
              _row("Total", rupiah(event['total'])),
              _row("DP", rupiah(event['dp'])),
              _row("Sisa", rupiah(event['sisa'])),

              pw.SizedBox(height: 30),

              pw.Container(height: 1, color: PdfColors.grey300),

              pw.SizedBox(height: 20),

              // 🔹 FOOTER
              pw.Center(
                child: pw.Text("Terima kasih atas kepercayaan Anda 🙏", style: pw.TextStyle(fontSize: 11, color: PdfColors.grey600)),
              ),
            ],
          );
        },
      ),
    );

    return pdf;
  }

  pw.Widget _row(String title, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(title),
          pw.Text(value, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
        ],
      ),
    );
  }
}
