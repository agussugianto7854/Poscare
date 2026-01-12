import 'package:flutter/material.dart';
import '../config.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});
  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _namaCtl = TextEditingController();
  final _emailCtl = TextEditingController();
  final _passCtl = TextEditingController();
  String _jenisKelamin = 'Laki-laki';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const SizedBox(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Tambah Data Admin",
              style: TextStyle(
                color: mainBlue,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            _buildLabel("Nama Lengkap"),
            TextField(controller: _namaCtl),
            const SizedBox(height: 15),
            _buildLabel("Email"),
            TextField(controller: _emailCtl),
            const SizedBox(height: 15),
            _buildLabel("Password"),
            TextField(controller: _passCtl, obscureText: true),
            const SizedBox(height: 15),
            _buildLabel("Jenis Kelamin"),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: mainBlue),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _jenisKelamin,
                  isExpanded: true,
                  items: ['Laki-laki', 'Perempuan'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (newValue) =>
                      setState(() => _jenisKelamin = newValue!),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _handleSimpan,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text("Simpan"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text("Batal"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(text, style: const TextStyle(color: mainBlue, fontSize: 14)),
    );
  }

  void _handleSimpan() {
    if (_namaCtl.text.isEmpty ||
        _emailCtl.text.isEmpty ||
        _passCtl.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Data tidak boleh kosong")));
      return;
    }
    databaseUser.add({
      'username': _emailCtl.text,
      'password': _passCtl.text,
      'nama': _namaCtl.text,
      'role': 'Admin',
      'jk': _jenisKelamin,
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Data Admin Berhasil Ditambahkan!")),
    );
    Navigator.pop(context);
  }
}
