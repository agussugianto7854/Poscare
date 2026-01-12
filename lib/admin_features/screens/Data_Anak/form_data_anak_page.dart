import 'package:flutter/material.dart';
import '../config.dart'; // Import config untuk akses globalDataAnak & Warna

class FormDataAnakPage extends StatefulWidget {
  final Map<String, dynamic>? dataEdit; // Data jika mode edit
  final int? indexEdit; // Index array jika mode edit

  const FormDataAnakPage({super.key, this.dataEdit, this.indexEdit});

  @override
  State<FormDataAnakPage> createState() => _FormDataAnakPageState();
}

class _FormDataAnakPageState extends State<FormDataAnakPage> {
  // Controllers
  late TextEditingController nikCtl;
  late TextEditingController namaCtl;
  late TextEditingController tempatLahirCtl;
  late TextEditingController tglLahirCtl;
  late TextEditingController anakKeCtl;
  late TextEditingController ibuCtl;

  // Dropdown Values
  late String selectedJk;
  late String selectedGolDarah;

  @override
  void initState() {
    super.initState();
    // Inisialisasi data (jika edit, ambil data lama. jika baru, kosongkan)
    nikCtl = TextEditingController(text: widget.dataEdit?['nik']);
    namaCtl = TextEditingController(text: widget.dataEdit?['nama']);
    tempatLahirCtl = TextEditingController(
      text: widget.dataEdit?['tempat_lahir'],
    );
    tglLahirCtl = TextEditingController(text: widget.dataEdit?['tgl_lahir']);
    anakKeCtl = TextEditingController(text: widget.dataEdit?['anak_ke']);
    ibuCtl = TextEditingController(text: widget.dataEdit?['ibu']);

    selectedJk = widget.dataEdit?['jk'] ?? 'Laki-laki';
    selectedGolDarah = widget.dataEdit?['gol_darah'] ?? 'A';
  }

  @override
  void dispose() {
    nikCtl.dispose();
    namaCtl.dispose();
    tempatLahirCtl.dispose();
    tglLahirCtl.dispose();
    anakKeCtl.dispose();
    ibuCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          widget.dataEdit == null ? "Tambah Data Anak" : "Edit Data Anak",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ROW 1
            _buildTwoColumnRow(
              _buildLabelInput("NIK Anak", TextField(controller: nikCtl)),
              _buildLabelInput("Nama Anak", TextField(controller: namaCtl)),
            ),
            const SizedBox(height: 15),

            // ROW 2
            _buildTwoColumnRow(
              _buildLabelInput(
                "Tempat Lahir Anak",
                TextField(controller: tempatLahirCtl),
              ),
              _buildLabelInput(
                "Tanggal Lahir Anak",
                TextField(
                  controller: tglLahirCtl,
                  readOnly: true,
                  decoration: const InputDecoration(
                    hintText: "hh/bb/tttt",
                    suffixIcon: Icon(Icons.calendar_today, size: 20),
                  ),
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );
                    if (pickedDate != null) {
                      setState(() {
                        tglLahirCtl.text =
                            "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                      });
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 15),

            // ROW 3
            _buildTwoColumnRow(
              _buildLabelInput("Anak Ke", TextField(controller: anakKeCtl)),
              _buildLabelInput(
                "Gol Darah Anak",
                DropdownButtonFormField<String>(
                  value: selectedGolDarah,
                  items: ['A', 'B', 'AB', 'O']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setState(() => selectedGolDarah = v!),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // ROW 4
            _buildTwoColumnRow(
              _buildLabelInput(
                "Jenis Kelamin",
                DropdownButtonFormField<String>(
                  value: selectedJk,
                  items: ['Laki-laki', 'Perempuan']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setState(() => selectedJk = v!),
                ),
              ),
              _buildLabelInput(
                "Nama Ibu",
                TextField(
                  controller: ibuCtl,
                  decoration: InputDecoration(
                    hintText: "Pencarian untuk nama ibu",
                    suffixIcon: Container(
                      margin: const EdgeInsets.all(5),
                      color: mainBlue,
                      child: const Icon(
                        Icons.search,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // TOMBOL AKSI
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mainBlue,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: _handleSave,
                    child: const Text(
                      "Simpan",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Batal",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleSave() {
    if (nikCtl.text.isEmpty || namaCtl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mohon lengkapi data NIK dan Nama")),
      );
      return;
    }

    final newData = {
      'nik': nikCtl.text,
      'nama': namaCtl.text,
      'jk': selectedJk,
      'ibu': ibuCtl.text,
      'tempat_lahir': tempatLahirCtl.text,
      'tgl_lahir': tglLahirCtl.text,
      'anak_ke': anakKeCtl.text,
      'gol_darah': selectedGolDarah,
      // Default data pelengkap agar detail tidak null
      'no_kk': widget.dataEdit?['no_kk'] ?? '-',
      'nama_ayah': widget.dataEdit?['nama_ayah'] ?? '-',
      'alamat': widget.dataEdit?['alamat'] ?? 'Alamat Baru',
    };

    // Update Global Variable langsung
    if (widget.dataEdit == null) {
      // Tambah Data Baru
      globalDataAnak.add(newData);
    } else {
      // Edit Data Lama
      if (widget.indexEdit != null) {
        globalDataAnak[widget.indexEdit!] = newData;
      }
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Data Berhasil Disimpan")));
    Navigator.pop(context, true); // Kembali dengan sinyal sukses
  }

  // --- HELPER UI ---
  Widget _buildLabelInput(String label, Widget inputWidget) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: mainBlue,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 5),
        inputWidget,
      ],
    );
  }

  Widget _buildTwoColumnRow(Widget left, Widget right) {
    return Row(
      children: [
        Expanded(child: left),
        const SizedBox(width: 15),
        Expanded(child: right),
      ],
    );
  }
}
