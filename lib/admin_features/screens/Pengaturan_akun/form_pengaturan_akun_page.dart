import 'package:flutter/material.dart';
import 'package:poscare/admin_features/screens/config.dart';

class FormPengaturanAkunPage extends StatefulWidget {
  final Map<String, dynamic>? dataEdit;
  final int? indexEdit;

  const FormPengaturanAkunPage({super.key, this.dataEdit, this.indexEdit});

  @override
  State<FormPengaturanAkunPage> createState() => _FormPengaturanAkunPageState();
}

class _FormPengaturanAkunPageState extends State<FormPengaturanAkunPage> {
  late TextEditingController namaCtl;
  late TextEditingController emailCtl;
  late TextEditingController passwordCtl;
  String? selectedJK;

  @override
  void initState() {
    super.initState();
    namaCtl = TextEditingController(text: widget.dataEdit?['nama']);
    emailCtl = TextEditingController(text: widget.dataEdit?['email']);
    passwordCtl = TextEditingController(text: widget.dataEdit?['password']);
    selectedJK = widget.dataEdit?['jk']; // Bisa null jika tambah baru
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.dataEdit == null ? "Tambah Data Admin" : "Edit Data Admin",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildLabelInput("Nama Lengkap", namaCtl),
            const SizedBox(height: 15),
            _buildLabelInput("Email", emailCtl),
            const SizedBox(height: 15),
            _buildLabelInput("Password", passwordCtl, isPassword: true),
            const SizedBox(height: 15),

            // Dropdown Jenis Kelamin
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Jenis Kelamin",
                  style: TextStyle(
                    color: mainBlue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      value: selectedJK,
                      hint: const Text("Pilih Jenis Kelamin"),
                      items: ["Laki-laki", "Perempuan"]
                          .map(
                            (e) => DropdownMenuItem(value: e, child: Text(e)),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => selectedJK = v),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Tombol Simpan & Batal
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: inputCyan),
                  onPressed: _handleSave,
                  child: const Text(
                    "Simpan",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    "Batal",
                    style: TextStyle(color: Colors.black),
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
    if (namaCtl.text.isEmpty || emailCtl.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Lengkapi data!")));
      return;
    }

    final newData = {
      'nama': namaCtl.text,
      'email': emailCtl.text,
      'password': passwordCtl.text,
      'jk': selectedJK ?? "-",
    };

    if (widget.dataEdit == null) {
      globalDataAkun.add(newData);
    } else {
      if (widget.indexEdit != null) {
        globalDataAkun[widget.indexEdit!] = newData;
      }
    }
    Navigator.pop(context, true);
  }

  Widget _buildLabelInput(
    String label,
    TextEditingController ctrl, {
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: mainBlue, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: ctrl,
          obscureText: isPassword,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
          ),
        ),
      ],
    );
  }
}
