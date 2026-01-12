import 'package:flutter/material.dart'; // Import config (Pastikan path benar)
import 'package:poscare/admin_features/screens/config.dart';
import 'form_data_posyandu_page.dart'; // Import form

class HalamanDataPosyandu extends StatefulWidget {
  const HalamanDataPosyandu({super.key});

  @override
  State<HalamanDataPosyandu> createState() => _HalamanDataPosyanduState();
}

class _HalamanDataPosyanduState extends State<HalamanDataPosyandu> {
  final TextEditingController _searchCtrl = TextEditingController();

  // Filter Data
  List<Map<String, dynamic>> get _filteredData {
    if (_searchCtrl.text.isEmpty) return globalDataPosyandu;
    return globalDataPosyandu
        .where(
          (item) => item['nama_anak']!.toString().toLowerCase().contains(
            _searchCtrl.text.toLowerCase(),
          ),
        )
        .toList();
  }

  // Navigasi ke Form (Tambah/Edit)
  void _navigateToForm(
    String title, {
    Map<String, dynamic>? dataEdit,
    int? indexEdit,
  }) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormDataPosyanduPage(
          title: title, // Kirim judul form
          dataEdit: dataEdit,
          indexEdit: indexEdit,
        ),
      ),
    );
    // Refresh tabel jika ada perubahan data
    if (result == true) {
      setState(() {});
    }
  }

  // Hapus Data
  void _deleteData(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Data?"),
        content: const Text("Yakin ingin menghapus data ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() {
                globalDataPosyandu.removeAt(index);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Data berhasil dihapus")),
              );
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Tabel Data Posyandu",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // HEADER: SEARCH & TOMBOL TAMBAH
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: "Cari Nama Anak ..",
                      contentPadding: const EdgeInsets.only(
                        left: 15,
                        bottom: 5,
                      ),
                      suffixIcon: Container(
                        decoration: const BoxDecoration(
                          color: inputCyan,
                          borderRadius: BorderRadius.horizontal(
                            right: Radius.circular(5),
                          ),
                        ),
                        child: const Icon(
                          Icons.search,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(color: mainBlue),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // TOMBOL TAMBAH (Row untuk 2 tombol)
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => _navigateToForm("Tambah Data Posyandu"),
                  style: ElevatedButton.styleFrom(backgroundColor: inputCyan),
                  icon: const Icon(Icons.add, size: 16, color: Colors.white),
                  label: const Text(
                    "Tambah Data +",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),
                // Tombol Tambahan (Opsional sesuai gambar/permintaan)
                ElevatedButton.icon(
                  onPressed: () => _navigateToForm("Data Terlambat Imunisasi"),
                  style: ElevatedButton.styleFrom(backgroundColor: inputCyan),
                  icon: const Icon(
                    Icons.warning_amber_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                  label: const Text(
                    "Data Terlambat",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // TABEL DATA
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: MaterialStateProperty.all(Colors.white),
                    headingTextStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: mainBlue,
                    ),
                    dataRowColor: MaterialStateProperty.all(Colors.white),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: mainBlue, width: 2),
                      ),
                    ),
                    columns: const [
                      DataColumn(label: Text("Nama Anak")),
                      DataColumn(label: Text("TB (cm)")),
                      DataColumn(label: Text("BB (kg)")),
                      DataColumn(label: Text("Umur (bln)")),
                      DataColumn(label: Text("Tgl Posyandu")),
                      DataColumn(label: Text("Vaksin")), // Kolom Vaksin
                      DataColumn(label: Text("Kondisi")), // Kolom Kondisi
                      DataColumn(label: Text("Action")),
                    ],
                    rows: List.generate(_filteredData.length, (index) {
                      final item = _filteredData[index];
                      int originalIndex = globalDataPosyandu.indexOf(item);

                      // Menangani vaksin (bisa berupa String atau List)
                      String vaksinText = "-";
                      if (item['vaksin'] is List) {
                        vaksinText = (item['vaksin'] as List).join(", ");
                      } else if (item['vaksin'] is String) {
                        vaksinText = item['vaksin'];
                      }

                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              item['nama_anak'] ?? "-",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['tb'] ?? "-",
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['bb'] ?? "-",
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['umur'] ?? "-",
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['tgl_posyandu'] ?? "-",
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            SizedBox(
                              width: 120, // Batasi lebar kolom vaksin biar rapi
                              child: Text(
                                vaksinText,
                                style: const TextStyle(color: mainBlue),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['kondisi'] ?? "-",
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),

                          // TOMBOL AKSI
                          DataCell(
                            Row(
                              children: [
                                _actionButton(Icons.edit, inputCyan, () {
                                  _navigateToForm(
                                    "Edit Data Posyandu",
                                    dataEdit: item,
                                    indexEdit: originalIndex,
                                  );
                                }),
                                const SizedBox(width: 5),
                                _actionButton(Icons.delete, Colors.red, () {
                                  _deleteData(originalIndex);
                                }),
                              ],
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

  Widget _actionButton(IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }
}
