import 'package:flutter/material.dart';
import 'package:poscare/admin_features/screens/config.dart';
// PERBAIKAN IMPORT: Pastikan mundur 2 folder ke belakang

class FormEdukasiPage extends StatefulWidget {
  final Map<String, dynamic>? dataEdit;
  final int? indexEdit;

  const FormEdukasiPage({super.key, this.dataEdit, this.indexEdit});

  @override
  State<FormEdukasiPage> createState() => _FormEdukasiPageState();
}

class _FormEdukasiPageState extends State<FormEdukasiPage> {
  late TextEditingController judulCtl;
  late TextEditingController isiCtl;

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller, isi jika mode edit
    judulCtl = TextEditingController(text: widget.dataEdit?['judul']);
    isiCtl = TextEditingController(text: widget.dataEdit?['isi']);
  }

  @override
  void dispose() {
    judulCtl.dispose();
    isiCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.dataEdit == null ? "Tambah Edukasi" : "Edit Edukasi",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        // Pastikan mainBlue diambil dari config.dart
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Input Judul
            _buildLabelInput(
              "Judul Edukasi",
              TextField(
                controller: judulCtl,
                decoration: const InputDecoration(
                  hintText: "Masukkan judul artikel...",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Input Isi (Multiline)
            _buildLabelInput(
              "Isi Artikel",
              TextField(
                controller: isiCtl,
                maxLines: 5, // Kotak lebih besar
                decoration: const InputDecoration(
                  hintText: "Tulis isi edukasi di sini...",
                  border: OutlineInputBorder(),
                ),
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

  // Fungsi Simpan
  void _handleSave() {
    if (judulCtl.text.isEmpty || isiCtl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Judul dan Isi tidak boleh kosong!")),
      );
      return;
    }

    final newData = {
      'judul': judulCtl.text,
      'isi': isiCtl.text,
      'foto': '', // Default kosong dulu
    };

    setState(() {
      if (widget.dataEdit == null) {
        // Mode Tambah
        // Pastikan globalDataEdukasi ada di config.dart
        globalDataEdukasi.add(newData);
      } else {
        // Mode Edit
        if (widget.indexEdit != null) {
          globalDataEdukasi[widget.indexEdit!] = newData;
        }
      }
    });

    Navigator.pop(context, true); // Kembali dan refresh
  }

  // Widget Helper untuk Label + Input
  Widget _buildLabelInput(String label, Widget input) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: mainBlue, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        input,
      ],
    );
  }
}
