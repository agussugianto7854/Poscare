import 'package:flutter/material.dart';
import 'package:poscare/admin_features/screens/config.dart';
import 'form_data_orangtua_page.dart'; // Import form

class HalamanDataOrangTua extends StatefulWidget {
  const HalamanDataOrangTua({super.key});

  @override
  State<HalamanDataOrangTua> createState() => _HalamanDataOrangTuaState();
}

class _HalamanDataOrangTuaState extends State<HalamanDataOrangTua> {
  final TextEditingController _searchCtrl = TextEditingController();

  // Filter Data
  List<Map<String, dynamic>> get _filteredData {
    if (_searchCtrl.text.isEmpty) return globalDataOrangTua;
    return globalDataOrangTua
        .where(
          (item) => item['nama_ibu']!.toString().toLowerCase().contains(
            _searchCtrl.text.toLowerCase(),
          ),
        )
        .toList();
  }

  // --- FUNGSI 1: PINDAH KE FORM EDIT ---
  void _navigateToForm({Map<String, dynamic>? dataEdit, int? indexEdit}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            FormDataOrangTuaPage(dataEdit: dataEdit, indexEdit: indexEdit),
      ),
    );
    if (result == true) setState(() {});
  }

  // --- FUNGSI 2: HAPUS DATA ---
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
                globalDataOrangTua.removeAt(originalIndex);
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

  // --- FUNGSI 3: TAMPILKAN POP-UP DETAIL (SESUAI GAMBAR) ---
  void _showDetail(Map<String, dynamic> data) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          // Judul Pop-up
          title: const Center(
            child: Text(
              "Detail Orang Tua",
              style: TextStyle(
                color: mainBlue,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
          // Isi Pop-up (Tabel)
          content: SingleChildScrollView(
            child: Table(
              border: TableBorder.all(
                color: Colors.grey.shade400,
              ), // Garis Tabel
              columnWidths: const {
                0: FlexColumnWidth(1.2), // Kolom Kiri agak kecil
                1: FlexColumnWidth(2), // Kolom Kanan lebih lebar
              },
              children: [
                _buildDetailRow("Nomor KK", data['no_kk']),
                _buildDetailRow("NIK Ibu", data['nik_ibu']),
                _buildDetailRow("Nama Ibu", data['nama_ibu']),
                _buildDetailRow("Tempat Lahir Ibu", data['tempat_lahir_ibu']),
                _buildDetailRow("Tanggal Lahir Ibu", data['tgl_lahir_ibu']),
                _buildDetailRow("Golongan Darah Ibu", data['gol_darah_ibu']),
                _buildDetailRow("NIK Ayah", data['nik_ayah']),
                _buildDetailRow("Nama Ayah", data['nama_ayah']),
                _buildDetailRow("Alamat", data['alamat']),
                _buildDetailRow("Telepon", data['telepon']),
              ],
            ),
          ),
          // Tombol Tutup
          actions: [
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  "Tutup",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Helper untuk membuat Baris Tabel Detail
  TableRow _buildDetailRow(String label, String? value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            label,
            style: const TextStyle(
              color: mainBlue, // Warna Biru Sesuai Gambar
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            value ?? "-",
            style: const TextStyle(fontSize: 12, color: Colors.black87),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Tabel Data Orang Tua",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: mainBlue,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // HEADER SEARCH
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => _navigateToForm(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: inputCyan,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text("Tambah Data +"),
                ),
                const Spacer(),
                SizedBox(
                  width: 200,
                  height: 40,
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: "Cari Nama Ibu ..",
                      contentPadding: const EdgeInsets.only(
                        left: 15,
                        bottom: 5,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(color: mainBlue),
                      ),
                      suffixIcon: Container(
                        width: 40,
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
                    ),
                  ),
                ),
              ],
            ),
          ),

          // TABEL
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
                    fontSize: 13,
                  ),
                  dataTextStyle: const TextStyle(
                    fontSize: 12,
                    color: Colors.black87,
                  ),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: mainBlue, width: 2),
                    ),
                  ),
                  columns: const [
                    DataColumn(label: Text("No")),
                    DataColumn(label: Text("NO KK")),
                    DataColumn(label: Text("Nama Ibu")),
                    DataColumn(label: Text("Nama Ayah")),
                    DataColumn(label: Text("Telepon")),
                    DataColumn(label: Text("Action")),
                  ],
                  rows: List.generate(_filteredData.length, (index) {
                    final item = _filteredData[index];
                    int originalIndex = globalDataOrangTua.indexOf(item);

                    return DataRow(
                      cells: [
                        DataCell(
                          Text(
                            "${index + 1}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataCell(
                          Text(
                            item['no_kk']!,
                            style: const TextStyle(color: mainBlue),
                          ),
                        ),
                        DataCell(
                          Text(
                            item['nama_ibu']!,
                            style: const TextStyle(color: mainBlue),
                          ),
                        ),
                        DataCell(
                          Text(
                            item['nama_ayah']!,
                            style: const TextStyle(color: mainBlue),
                          ),
                        ),
                        DataCell(
                          Text(
                            item['telepon']!,
                            style: const TextStyle(color: mainBlue),
                          ),
                        ),
                        DataCell(
                          Row(
                            children: [
                              // Edit Button
                              _actionButton(Icons.edit, inputCyan, () {
                                _navigateToForm(
                                  dataEdit: item,
                                  indexEdit: originalIndex,
                                );
                              }),
                              const SizedBox(width: 5),
                              // Info Button (KLIK INI MUNCUL POPUP)
                              _actionButton(
                                Icons.info_outline,
                                Colors.amber,
                                () {
                                  _showDetail(item);
                                },
                              ),
                              const SizedBox(width: 5),
                              // Delete Button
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

          // Pagination Placeholder
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(bottom: 20, right: 20),
            child: Row(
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
                _pageBox(
                  child: const Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: mainBlue,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(icon, size: 16, color: Colors.white),
      ),
    );
  }

  Widget _pageBox({String? text, Widget? child, bool isActive = false}) {
    return Container(
      width: 30,
      height: 30,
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
                fontSize: 12,
              ),
            )
          : child,
    );
  }
}
