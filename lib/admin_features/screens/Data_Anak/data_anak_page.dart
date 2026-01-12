import 'package:flutter/material.dart';
import '../config.dart';
import 'form_data_anak_page.dart'; // IMPORT HALAMAN FORM BARU

class HalamanDataAnak extends StatefulWidget {
  const HalamanDataAnak({super.key});
  @override
  State<HalamanDataAnak> createState() => _HalamanDataAnakState();
}

class _HalamanDataAnakState extends State<HalamanDataAnak> {
  final TextEditingController _searchCtrl = TextEditingController();

  // Fungsi Filter Search
  List<Map<String, dynamic>> get _filteredData {
    if (_searchCtrl.text.isEmpty) return globalDataAnak;
    return globalDataAnak
        .where(
          (item) => item['nama'].toString().toLowerCase().contains(
            _searchCtrl.text.toLowerCase(),
          ),
        )
        .toList();
  }

  // --- NAVIGASI KE FORM HALAMAN BARU ---
  void _navigateToForm({Map<String, dynamic>? dataEdit, int? indexEdit}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            FormDataAnakPage(dataEdit: dataEdit, indexEdit: indexEdit),
      ),
    );

    // Jika kembali dari form dengan sukses, refresh tabel
    if (result == true) {
      setState(() {});
    }
  }

  // --- LOGIC: DETAIL ANAK (TETAP POP UP) ---
  void _showDetailDialog(Map<String, dynamic> data) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Center(
          child: Text(
            "Detail Anak",
            style: TextStyle(color: mainBlue, fontWeight: FontWeight.bold),
          ),
        ),
        content: SingleChildScrollView(
          child: Table(
            border: TableBorder.all(color: Colors.grey.shade400, width: 1),
            columnWidths: const {
              0: FlexColumnWidth(1.2),
              1: FlexColumnWidth(2),
            },
            children: [
              _buildTableRow("Nik Anak:", data['nik']),
              _buildTableRow("Nama Anak:", data['nama']),
              _buildTableRow("Tempat Lahir:", data['tempat_lahir'] ?? '-'),
              _buildTableRow("Tanggal Lahir:", data['tgl_lahir'] ?? '-'),
              _buildTableRow("Anak Ke:", data['anak_ke'] ?? '-'),
              _buildTableRow("Gol Darah:", data['gol_darah'] ?? '-'),
              _buildTableRow("Jenis Kelamin:", data['jk']),
              _buildTableRow("No KK:", data['no_kk'] ?? '-'),
              _buildTableRow("Nama Ibu:", data['ibu']),
              _buildTableRow("Nama Ayah:", data['nama_ayah'] ?? '-'),
              _buildTableRow("Alamat:", data['alamat'] ?? '-'),
            ],
          ),
        ),
        actions: [
          Center(
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: mainBlue),
                onPressed: () => Navigator.pop(ctx),
                child: const Text(
                  "Tutup",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  TableRow _buildTableRow(String label, String value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: mainBlue,
              fontSize: 12,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            value,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ),
      ],
    );
  }

  // --- LOGIC: DELETE DATA ---
  void _deleteData(int originalIndex) {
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
                globalDataAnak.removeAt(originalIndex);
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
      backgroundColor: mainBlue,
      appBar: AppBar(
        title: const Text(
          "Tabel Data Anak",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: mainBlue,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 10),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header: Tombol Tambah & Search
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => _navigateToForm(), // Pindah ke Halaman Baru
                  style: ElevatedButton.styleFrom(
                    backgroundColor: inputCyan,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  icon: const Icon(Icons.add, size: 18, color: Colors.white),
                  label: const Text(
                    "Tambah Data Anak +",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 250,
                  height: 40,
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: "Cari Nama Anak ..",
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 13,
                      ),
                      contentPadding: const EdgeInsets.only(
                        left: 15,
                        bottom: 5,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(color: mainBlue),
                      ),
                      suffixIcon: Container(
                        width: 40,
                        decoration: const BoxDecoration(
                          color: inputCyan,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(5),
                            bottomRight: Radius.circular(5),
                          ),
                        ),
                        child: const Icon(
                          Icons.search,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Tabel Data
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: MaterialStateProperty.all(Colors.white),
                    dataRowColor: MaterialStateProperty.all(Colors.white),
                    headingTextStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: mainBlue,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: mainBlue, width: 2),
                      ),
                    ),
                    columns: const [
                      DataColumn(label: Text("No")),
                      DataColumn(label: Text("NIK Anak")),
                      DataColumn(label: Text("Nama Anak")),
                      DataColumn(label: Text("Jenis Kelamin")),
                      DataColumn(label: Text("Nama Ibu")),
                      DataColumn(label: Text("Action")),
                    ],
                    rows: List.generate(_filteredData.length, (index) {
                      final item = _filteredData[index];
                      int originalIndex = globalDataAnak.indexOf(item);

                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              "${index + 1}",
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['nik'],
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['nama'],
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['jk'],
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ),
                          DataCell(
                            Text(
                              item['ibu'],
                              style: const TextStyle(color: mainBlue),
                            ),
                          ),
                          DataCell(
                            Row(
                              children: [
                                _actionIcon(
                                  Icons.info_outline,
                                  Colors.amber,
                                  () => _showDetailDialog(item),
                                ),
                                const SizedBox(width: 5),
                                _actionIcon(
                                  Icons.edit,
                                  inputCyan,
                                  // Edit Pindah ke Halaman Baru juga
                                  () => _navigateToForm(
                                    dataEdit: item,
                                    indexEdit: originalIndex,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                _actionIcon(
                                  Icons.delete,
                                  Colors.red,
                                  () => _deleteData(originalIndex),
                                ),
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

            // Pagination (Visual Saja)
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _pageBox(
                  child: const Icon(
                    Icons.chevron_left,
                    size: 16,
                    color: mainBlue,
                  ),
                ),
                const SizedBox(width: 5),
                _pageBox(text: "1", isActive: true),
                const SizedBox(width: 5),
                _pageBox(text: "2"),
                const SizedBox(width: 5),
                _pageBox(text: "3"),
                const SizedBox(width: 5),
                _pageBox(text: "4"),
                const SizedBox(width: 5),
                _pageBox(
                  child: const Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: mainBlue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---
  Widget _actionIcon(IconData icon, Color color, VoidCallback onTap) {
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

  Widget _pageBox({String? text, Widget? child, bool isActive = false}) {
    return Container(
      width: 35,
      height: 35,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isActive ? mainBlue : Colors.white,
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(4),
      ),
      child: text != null
          ? Text(
              text,
              style: TextStyle(
                color: isActive ? Colors.white : mainBlue,
                fontWeight: FontWeight.bold,
              ),
            )
          : child,
    );
  }
}
