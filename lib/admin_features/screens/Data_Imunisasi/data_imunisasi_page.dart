import 'package:flutter/material.dart';
import 'package:poscare/admin_features/screens/config.dart';

import 'form_data_imunisasi_page.dart';

class HalamanDataImunisasi extends StatefulWidget {
  const HalamanDataImunisasi({super.key});

  @override
  State<HalamanDataImunisasi> createState() => _HalamanDataImunisasiState();
}

class _HalamanDataImunisasiState extends State<HalamanDataImunisasi> {
  final TextEditingController _searchCtrl = TextEditingController();

  // Filter Data
  List<Map<String, dynamic>> get _filteredData {
    if (_searchCtrl.text.isEmpty) return globalDataImunisasi;
    return globalDataImunisasi
        .where(
          (item) => item['nama_vaksin']!.toString().toLowerCase().contains(
            _searchCtrl.text.toLowerCase(),
          ),
        )
        .toList();
  }

  // Navigasi ke Form
  void _navigateToForm({Map<String, dynamic>? dataEdit, int? indexEdit}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            FormDataImunisasiPage(dataEdit: dataEdit, indexEdit: indexEdit),
      ),
    );
    if (result == true) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Tabel Data Imunisasi",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // Header: Tombol Tambah & Search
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
                  label: const Text("Tambah Imunisasi +"),
                ),
                const Spacer(),
                SizedBox(
                  width: 200,
                  height: 40,
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: "Cari Nama Vaksin ..",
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
          ),

          // Tabel Data
          Expanded(
            child: SingleChildScrollView(
              child: SizedBox(
                width: double.infinity, // Agar tabel selebar layar
                child: DataTable(
                  headingRowColor: MaterialStateProperty.all(Colors.white),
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
                    DataColumn(label: Text("Nama Vaksin")),
                    DataColumn(label: Text("Action")),
                  ],
                  rows: List.generate(_filteredData.length, (index) {
                    final item = _filteredData[index];
                    int originalIndex = globalDataImunisasi.indexOf(item);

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
                            item['nama_vaksin'],
                            style: const TextStyle(color: mainBlue),
                          ),
                        ),
                        DataCell(
                          InkWell(
                            onTap: () => _navigateToForm(
                              dataEdit: item,
                              indexEdit: originalIndex,
                            ),
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: inputCyan,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: const Icon(
                                Icons.edit,
                                size: 18,
                                color: Colors.white,
                              ),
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

          // Pagination Dummy (Visual Saja)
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
                _pageBox(text: "2"),
                const SizedBox(width: 5),
                _pageBox(text: "3"),
                const SizedBox(width: 5),
                _pageBox(text: "4"),
                const SizedBox(width: 5),
                _pageBox(text: "5"),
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
