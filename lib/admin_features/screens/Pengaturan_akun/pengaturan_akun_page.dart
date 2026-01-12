import 'package:flutter/material.dart';
// Pastikan path config ini benar sesuai struktur foldermu
import 'package:poscare/admin_features/screens/config.dart';
// Pastikan file form ini ada di folder yang sama (Pengaturan_Akun)
import 'form_pengaturan_akun_page.dart';

class HalamanPengaturanAkun extends StatefulWidget {
  const HalamanPengaturanAkun({super.key});

  @override
  State<HalamanPengaturanAkun> createState() => _HalamanPengaturanAkunState();
}

class _HalamanPengaturanAkunState extends State<HalamanPengaturanAkun> {
  final TextEditingController _searchCtrl = TextEditingController();

  List<Map<String, dynamic>> get _filteredData {
    if (_searchCtrl.text.isEmpty) return globalDataAkun;
    return globalDataAkun
        .where(
          (item) => item['nama']!.toString().toLowerCase().contains(
            _searchCtrl.text.toLowerCase(),
          ),
        )
        .toList();
  }

  void _navigateToForm({Map<String, dynamic>? dataEdit, int? indexEdit}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            FormPengaturanAkunPage(dataEdit: dataEdit, indexEdit: indexEdit),
      ),
    );
    if (result == true) setState(() {});
  }

  void _deleteData(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Admin?"),
        content: const Text("Yakin ingin menghapus data ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() => globalDataAkun.removeAt(index));
              Navigator.pop(ctx);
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
          "Tabel Pengaturan Data Akun",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header: Tambah & Search
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => _navigateToForm(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: inputCyan,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text("Tambah Data Admin +"),
                ),
                const Spacer(),
                SizedBox(
                  width: 200,
                  height: 40,
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: "Cari Nama Admin ...",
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
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Tabel
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  // --- PERBAIKAN: Ganti MaterialStateProperty jadi WidgetStateProperty ---
                  headingRowColor: WidgetStateProperty.all(Colors.white),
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
                    DataColumn(label: Text("Nama Lengkap")),
                    DataColumn(label: Text("Email")),
                    DataColumn(label: Text("Jenis Kelamin")),
                    DataColumn(label: Text("Action")),
                  ],
                  rows: List.generate(_filteredData.length, (index) {
                    final item = _filteredData[index];
                    int originalIndex = globalDataAkun.indexOf(item);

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
                            item['nama'],
                            style: const TextStyle(color: mainBlue),
                          ),
                        ),
                        DataCell(
                          Text(
                            item['email'],
                            style: const TextStyle(color: mainBlue),
                          ),
                        ),
                        DataCell(
                          Text(
                            item['jk'],
                            style: const TextStyle(color: mainBlue),
                          ),
                        ),
                        DataCell(
                          Row(
                            children: [
                              _actionButton(
                                Icons.edit,
                                inputCyan,
                                () => _navigateToForm(
                                  dataEdit: item,
                                  indexEdit: originalIndex,
                                ),
                              ),
                              const SizedBox(width: 5),
                              _actionButton(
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

            // Pagination (Visual)
            const SizedBox(height: 10),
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
              ),
            )
          : child,
    );
  }
}
