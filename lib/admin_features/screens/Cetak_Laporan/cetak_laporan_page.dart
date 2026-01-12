import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:poscare/admin_features/screens/config.dart';
import 'package:printing/printing.dart';

class HalamanCetakLaporan extends StatefulWidget {
  const HalamanCetakLaporan({super.key});

  @override
  State<HalamanCetakLaporan> createState() => _HalamanCetakLaporanState();
}

class _HalamanCetakLaporanState extends State<HalamanCetakLaporan> {
  // Filter Bulan
  String selectedMonth = "Juni";
  final List<String> months = [
    "Januari",
    "Februari",
    "Maret",
    "April",
    "Mei",
    "Juni",
    "Juli",
    "Agustus",
    "September",
    "Oktober",
    "November",
    "Desember",
  ];

  // Ambil Data Laporan dari Config
  List<Map<String, dynamic>> get _laporanData {
    return globalDataPosyandu;
  }

  // --- FUNGSI CETAK PDF (INTI FITUR INI) ---
  Future<void> _handlePrint() async {
    final doc = pw.Document();

    // Font untuk PDF (Default font)
    final font = await PdfGoogleFonts.nunitoExtraLight();

    // Buat Halaman PDF
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              // --- 1. KOP SURAT (Header) ---
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.only(bottom: 10),
                decoration: const pw.BoxDecoration(
                  border: pw.Border(bottom: pw.BorderSide(width: 2)),
                ),
                child: pw.Column(
                  children: [
                    pw.Text(
                      "PEMERINTAH KOTA BANDUNG",
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      "DINAS KESEHATAN",
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      "POSYANDU BOJONGLOA",
                      style: pw.TextStyle(
                        fontSize: 16,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      "JL. SOEKARNO-HATTA NO.89 CIBADUYUT, KECAMATAN BOJONGLOA, KOTA BANDUNG 12992 JAWA BARAT",
                      style: const pw.TextStyle(fontSize: 10),
                      textAlign: pw.TextAlign.center,
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 20),

              // --- 2. TABEL DATA ---
              pw.Table.fromTextArray(
                headers: [
                  'Nama Anak',
                  'TB (cm)',
                  'BB (kg)',
                  'Umur',
                  'Tanggal',
                  'Vaksin',
                ],
                data: _laporanData.map((item) {
                  // Format Vaksin (Pisahkan koma dengan baris baru di PDF)
                  String vaksinRaw = "";
                  if (item['vaksin'] is List) {
                    vaksinRaw = (item['vaksin'] as List).join("\n");
                  } else {
                    vaksinRaw = item['vaksin'].toString();
                  }

                  return [
                    item['nama_anak'],
                    item['tb'],
                    item['bb'],
                    item['umur'],
                    item['tgl_posyandu'],
                    vaksinRaw,
                  ];
                }).toList(),
                headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                headerDecoration: const pw.BoxDecoration(
                  color: PdfColors.grey200,
                ),
                cellHeight: 30,
                cellAlignments: {
                  0: pw.Alignment.centerLeft,
                  1: pw.Alignment.center,
                  2: pw.Alignment.center,
                  3: pw.Alignment.center,
                  4: pw.Alignment.center,
                  5: pw.Alignment.centerLeft,
                },
              ),
            ],
          );
        },
      ),
    );

    // Tampilkan Preview Cetak
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => doc.save(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Tabel Data Laporan Posyandu",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // --- HEADER FILTER & PRINT ---
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _handlePrint, // Panggil Fungsi Cetak
                  style: ElevatedButton.styleFrom(
                    backgroundColor: inputCyan,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                  icon: const Icon(Icons.print, size: 18, color: Colors.white),
                  label: const Text(
                    "Cetak PDF",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 15),
                // Dropdown Filter Bulan (Visual Saja)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: inputCyan,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedMonth,
                      dropdownColor: inputCyan,
                      icon: const Icon(
                        Icons.calendar_today,
                        color: Colors.white,
                        size: 18,
                      ),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      items: months.map((String month) {
                        return DropdownMenuItem<String>(
                          value: month,
                          child: Text("Filter Bulan: $month"),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => selectedMonth = val!),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // --- TABEL PREVIEW DI LAYAR HP ---
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: WidgetStateProperty.all(Colors.white),
                    headingTextStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: mainBlue,
                    ),
                    dataRowColor: WidgetStateProperty.all(Colors.white),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: mainBlue, width: 2),
                      ),
                    ),
                    columns: const [
                      DataColumn(label: Text("Nama Anak")),
                      DataColumn(label: Text("TB (cm)")),
                      DataColumn(label: Text("BB (kg)")),
                      DataColumn(label: Text("Umur")),
                      DataColumn(label: Text("Tanggal")),
                      DataColumn(label: Text("Vaksin")),
                    ],
                    rows: List.generate(_laporanData.length, (index) {
                      final item = _laporanData[index];
                      String vaksinText = "-";
                      if (item['vaksin'] is List) {
                        vaksinText = (item['vaksin'] as List).join("\n");
                      } else {
                        vaksinText = item['vaksin'].toString();
                      }

                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              item['nama_anak'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['tb'],
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['bb'],
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['umur'],
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['tgl_posyandu'],
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            Text(
                              vaksinText,
                              style: const TextStyle(
                                color: mainBlue,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
