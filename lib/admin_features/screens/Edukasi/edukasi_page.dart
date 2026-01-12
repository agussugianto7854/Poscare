import 'package:flutter/material.dart';
import 'package:poscare/admin_features/screens/config.dart';
import 'form_edukasi_page.dart'; // Import form yang sudah kamu buat

class HalamanEdukasi extends StatefulWidget {
  const HalamanEdukasi({super.key});

  @override
  State<HalamanEdukasi> createState() => _HalamanEdukasiState();
}

class _HalamanEdukasiState extends State<HalamanEdukasi> {
  final TextEditingController _searchCtrl = TextEditingController();

  // Filter Data (Pencarian berdasarkan Judul)
  List<Map<String, dynamic>> get _filteredData {
    if (_searchCtrl.text.isEmpty) return globalDataEdukasi;
    return globalDataEdukasi
        .where(
          (item) => item['judul']!.toString().toLowerCase().contains(
            _searchCtrl.text.toLowerCase(),
          ),
        )
        .toList();
  }

  // --- FUNGSI PINDAH KE FORM ---
  void _navigateToForm({Map<String, dynamic>? dataEdit, int? indexEdit}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            FormEdukasiPage(dataEdit: dataEdit, indexEdit: indexEdit),
      ),
    );

    // Refresh tabel kalau ada data baru/edit
    if (result == true) {
      setState(() {});
    }
  }

  // --- FUNGSI HAPUS DATA ---
  void _deleteData(int originalIndex) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Edukasi?"),
        content: const Text("Yakin ingin menghapus artikel ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() {
                globalDataEdukasi.removeAt(originalIndex);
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
          "Tabel Edukasi",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // --- HEADER: TOMBOL TAMBAH & SEARCH ---
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => _navigateToForm(), // Panggil fungsi tambah
                  style: ElevatedButton.styleFrom(
                    backgroundColor: inputCyan,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text("Tambah Edukasi +"),
                ),
                const Spacer(),
                SizedBox(
                  width: 250,
                  height: 40,
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: "Cari Judul Edukasi ..",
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
            const SizedBox(height: 20),

            // --- TABEL DATA ---
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width, // Lebar full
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
                      columnSpacing: 20,
                      columns: const [
                        DataColumn(label: Text("No")),
                        DataColumn(label: Text("Judul")),
                        DataColumn(label: Text("Isi")),
                        DataColumn(label: Text("Foto")),
                        DataColumn(label: Text("Action")),
                      ],
                      rows: List.generate(_filteredData.length, (index) {
                        final item = _filteredData[index];
                        int originalIndex = globalDataEdukasi.indexOf(item);

                        return DataRow(
                          cells: [
                            DataCell(
                              Text(
                                "${index + 1}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            // Judul (Kita batasi panjangnya biar rapi)
                            DataCell(
                              SizedBox(
                                width: 150,
                                child: Text(
                                  item['judul'],
                                  style: const TextStyle(color: mainBlue),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),

                            // Isi (Kita batasi panjangnya)
                            DataCell(
                              SizedBox(
                                width: 200,
                                child: Text(
                                  item['isi'],
                                  style: const TextStyle(color: mainBlue),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ),

                            // Foto (Placeholder Lingkaran)
                            DataCell(
                              const CircleAvatar(
                                radius: 15,
                                backgroundColor: Colors.grey,
                                // Nanti bisa diganti Image.network/asset kalau sudah ada foto
                                child: Icon(
                                  Icons.image,
                                  size: 15,
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            // Action Buttons
                            DataCell(
                              Row(
                                children: [
                                  _actionButton(Icons.edit, inputCyan, () {
                                    _navigateToForm(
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
            ),
          ],
        ),
      ),
    );
  }

  // Widget Tombol Kecil (Edit/Hapus)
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
