import 'package:flutter/material.dart';
import 'package:poscare/admin_features/screens/config.dart';
// Pastikan path ini benar mengarah ke lib/config.dart

class FormDataOrangTuaPage extends StatefulWidget {
  final Map<String, dynamic>? dataEdit;
  final int? indexEdit;

  const FormDataOrangTuaPage({super.key, this.dataEdit, this.indexEdit});

  @override
  State<FormDataOrangTuaPage> createState() => _FormDataOrangTuaPageState();
}

class _FormDataOrangTuaPageState extends State<FormDataOrangTuaPage> {
  // Controllers
  late TextEditingController noKkCtl;
  late TextEditingController nikIbuCtl;
  late TextEditingController namaIbuCtl;
  late TextEditingController tempatLahirIbuCtl;
  late TextEditingController tglLahirIbuCtl;
  late TextEditingController nikAyahCtl;
  late TextEditingController namaAyahCtl;
  late TextEditingController alamatCtl;
  late TextEditingController teleponCtl;

  late String selectedGolDarahIbu;

  @override
  void initState() {
    super.initState();
    // Inisialisasi Data (Isi jika mode edit, kosong jika tambah)
    noKkCtl = TextEditingController(text: widget.dataEdit?['no_kk']);
    nikIbuCtl = TextEditingController(text: widget.dataEdit?['nik_ibu']);
    namaIbuCtl = TextEditingController(text: widget.dataEdit?['nama_ibu']);
    tempatLahirIbuCtl = TextEditingController(
      text: widget.dataEdit?['tempat_lahir_ibu'],
    );
    tglLahirIbuCtl = TextEditingController(
      text: widget.dataEdit?['tgl_lahir_ibu'],
    );
    nikAyahCtl = TextEditingController(text: widget.dataEdit?['nik_ayah']);
    namaAyahCtl = TextEditingController(text: widget.dataEdit?['nama_ayah']);
    alamatCtl = TextEditingController(text: widget.dataEdit?['alamat']);
    teleponCtl = TextEditingController(text: widget.dataEdit?['telepon']);

    selectedGolDarahIbu = widget.dataEdit?['gol_darah_ibu'] ?? 'A';
  }

  @override
  void dispose() {
    noKkCtl.dispose();
    nikIbuCtl.dispose();
    namaIbuCtl.dispose();
    tempatLahirIbuCtl.dispose();
    tglLahirIbuCtl.dispose();
    nikAyahCtl.dispose();
    namaAyahCtl.dispose();
    alamatCtl.dispose();
    teleponCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.dataEdit == null ? "Tambah Data Orang Tua" : "Edit Data Ibu",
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
            // ROW 1: NO KK & NIK IBU
            _buildTwoColumnRow(
              _buildLabelInput("NO KK", TextField(controller: noKkCtl)),
              _buildLabelInput("NIK Ibu", TextField(controller: nikIbuCtl)),
            ),
            const SizedBox(height: 15),

            // ROW 2: Nama Ibu & Tempat Lahir
            _buildTwoColumnRow(
              _buildLabelInput("Nama Ibu", TextField(controller: namaIbuCtl)),
              _buildLabelInput(
                "Tempat Lahir Ibu",
                TextField(controller: tempatLahirIbuCtl),
              ),
            ),
            const SizedBox(height: 15),

            // ROW 3: Tanggal Lahir & Gol Darah
            _buildTwoColumnRow(
              _buildLabelInput(
                "Tanggal Lahir Ibu",
                TextField(
                  controller: tglLahirIbuCtl,
                  readOnly: true,
                  decoration: const InputDecoration(
                    suffixIcon: Icon(Icons.calendar_today, size: 20),
                  ),
                  onTap: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      setState(() {
                        tglLahirIbuCtl.text =
                            "${picked.day}/${picked.month}/${picked.year}";
                      });
                    }
                  },
                ),
              ),
              _buildLabelInput(
                "Gol Darah Ibu",
                DropdownButtonFormField<String>(
                  value: selectedGolDarahIbu,
                  items: ['A', 'B', 'AB', 'O']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setState(() => selectedGolDarahIbu = v!),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // ROW 4: NIK Ayah & Nama Ayah
            _buildTwoColumnRow(
              _buildLabelInput("NIK Ayah", TextField(controller: nikAyahCtl)),
              _buildLabelInput("Nama Ayah", TextField(controller: namaAyahCtl)),
            ),
            const SizedBox(height: 15),

            // ROW 5: Alamat & Telepon
            _buildTwoColumnRow(
              _buildLabelInput("Alamat", TextField(controller: alamatCtl)),
              _buildLabelInput(
                "No Telepon",
                TextField(
                  controller: teleponCtl,
                  keyboardType: TextInputType.phone,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Tombol Simpan & Batal
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: mainBlue),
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
    if (noKkCtl.text.isEmpty || namaIbuCtl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lengkapi data wajib (NO KK, Nama Ibu)!")),
      );
      return;
    }

    final newData = {
      'no_kk': noKkCtl.text,
      'nik_ibu': nikIbuCtl.text,
      'nama_ibu': namaIbuCtl.text,
      'tempat_lahir_ibu': tempatLahirIbuCtl.text,
      'tgl_lahir_ibu': tglLahirIbuCtl.text,
      'gol_darah_ibu': selectedGolDarahIbu,
      'nik_ayah': nikAyahCtl.text,
      'nama_ayah': namaAyahCtl.text,
      'alamat': alamatCtl.text,
      'telepon': teleponCtl.text,
    };

    setState(() {
      if (widget.dataEdit == null) {
        // Mode Tambah
        globalDataOrangTua.add(newData);
      } else {
        // Mode Edit
        if (widget.indexEdit != null) {
          globalDataOrangTua[widget.indexEdit!] = newData;
        }
      }
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Data Berhasil Disimpan")));
    Navigator.pop(
      context,
      true,
    ); // Kembali ke halaman tabel dengan sinyal sukses
  }

  // --- Helper UI Widgets ---
  Widget _buildLabelInput(String label, Widget input) {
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
        input,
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
