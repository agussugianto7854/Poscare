import 'package:flutter/material.dart';
import 'package:poscare/admin_features/screens/config.dart';

class FormDataImunisasiPage extends StatefulWidget {
  final Map<String, dynamic>? dataEdit;
  final int? indexEdit;

  const FormDataImunisasiPage({super.key, this.dataEdit, this.indexEdit});

  @override
  State<FormDataImunisasiPage> createState() => _FormDataImunisasiPageState();
}

class _FormDataImunisasiPageState extends State<FormDataImunisasiPage> {
  late TextEditingController namaVaksinCtl;

  @override
  void initState() {
    super.initState();
    // Isi data jika mode edit
    namaVaksinCtl = TextEditingController(
      text: widget.dataEdit?['nama_vaksin'],
    );
  }

  @override
  void dispose() {
    namaVaksinCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.dataEdit == null
              ? "Tambah Data Imunisasi"
              : "Edit Data Imunisasi",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Input Nama Vaksin
            const Text(
              "Nama Vaksin",
              style: TextStyle(color: mainBlue, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            TextField(
              controller: namaVaksinCtl,
              decoration: const InputDecoration(
                hintText: "Masukkan nama vaksin...",
              ),
            ),
            const SizedBox(height: 30),

            // Tombol Simpan & Batal
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainBlue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _handleSave,
                  child: const Text("Simpan"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Batal"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleSave() {
    if (namaVaksinCtl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Nama Vaksin tidak boleh kosong!")),
      );
      return;
    }

    final newData = {'nama_vaksin': namaVaksinCtl.text};

    setState(() {
      if (widget.dataEdit == null) {
        // Mode Tambah
        globalDataImunisasi.add(newData);
      } else {
        // Mode Edit
        if (widget.indexEdit != null) {
          globalDataImunisasi[widget.indexEdit!] = newData;
        }
      }
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Data Berhasil Disimpan")));
    Navigator.pop(context, true);
  }
}
