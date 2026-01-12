import 'package:flutter/material.dart';
import 'package:poscare/admin_features/screens/config.dart';
// Import config (Relative Path Aman)

class FormDataPosyanduPage extends StatefulWidget {
  final String title; // Judul halaman (Tambah/Edit)
  final Map<String, dynamic>? dataEdit;
  final int? indexEdit;

  const FormDataPosyanduPage({
    super.key,
    required this.title,
    this.dataEdit,
    this.indexEdit,
  });

  @override
  State<FormDataPosyanduPage> createState() => _FormDataPosyanduPageState();
}

class _FormDataPosyanduPageState extends State<FormDataPosyanduPage> {
  // Controller Input
  final TextEditingController namaAnakCtl = TextEditingController();
  final TextEditingController tglLahirCtl = TextEditingController();
  final TextEditingController nikAnakCtl = TextEditingController();
  final TextEditingController tglPosyanduCtl = TextEditingController();
  final TextEditingController umurCtl = TextEditingController(); // Otomatis
  final TextEditingController bbCtl = TextEditingController();
  final TextEditingController tbCtl = TextEditingController();

  // State Pilihan
  String kondisi = "Sehat"; // Default

  // State Checkbox Vaksin
  bool isHepB = false;
  bool isBCG = false;
  bool isPolio = false;
  bool isDPT = false;
  bool isCampak = false;

  @override
  void initState() {
    super.initState();
    // Jika Mode Edit: Isi form dengan data lama
    if (widget.dataEdit != null) {
      namaAnakCtl.text = widget.dataEdit!['nama_anak'];
      tglPosyanduCtl.text = widget.dataEdit!['tgl_posyandu'];
      tbCtl.text = widget.dataEdit!['tb'];
      bbCtl.text = widget.dataEdit!['bb'];
      umurCtl.text = widget.dataEdit!['umur'];
      kondisi = widget.dataEdit!['kondisi'] ?? "Sehat";

      // Cek Vaksin yang sudah dipilih sebelumnya
      var vaksinList = widget.dataEdit!['vaksin'];
      // Bisa berupa String ("Hepatitis B, BCG") atau List (['Hepatitis B', 'BCG'])
      String vaksinString = "";
      if (vaksinList is List) {
        vaksinString = vaksinList.join(",");
      } else {
        vaksinString = vaksinList.toString();
      }

      if (vaksinString.contains("Hepatitis B")) isHepB = true;
      if (vaksinString.contains("BCG")) isBCG = true;
      if (vaksinString.contains("Polio")) isPolio = true;
      if (vaksinString.contains("DPT")) isDPT = true;
      if (vaksinString.contains("Campak")) isCampak = true;
    } else {
      // Jika Mode Tambah: Default Tanggal Hari Ini
      DateTime now = DateTime.now();
      tglPosyanduCtl.text = "${now.day}-${now.month}-${now.year}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.title, // Judul dinamis (Tambah Data Posyandu / Edit)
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- BAGIAN 1: DATA ANAK ---
            const Text(
              "Data Anak",
              style: TextStyle(
                color: mainBlue,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // Baris Nama Anak & Tombol Pilih
            Row(
              children: [
                Expanded(child: _buildInput("Nama Anak", namaAnakCtl)),
                const SizedBox(width: 10),
                Column(
                  children: [
                    const SizedBox(height: 25), // Spacer biar sejajar
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: inputCyan,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      onPressed: _showPilihAnakDialog, // Klik untuk pilih anak
                      child: const Text(
                        "Pilih",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Baris NIK & Tgl Lahir (ReadOnly)
            Row(
              children: [
                Expanded(
                  child: _buildInput("NIK Anak", nikAnakCtl, readOnly: true),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildInput(
                    "Tanggal Lahir Anak",
                    tglLahirCtl,
                    readOnly: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(thickness: 2, color: Colors.grey), // Garis Pembatas
            const SizedBox(height: 10),

            // --- BAGIAN 2: DATA POSYANDU ---
            const Text(
              "Data Posyandu",
              style: TextStyle(
                color: mainBlue,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // Baris Tgl Posyandu & Umur
            Row(
              children: [
                Expanded(
                  child: _buildInput(
                    "Tanggal Posyandu",
                    tglPosyanduCtl,
                    icon: Icons.calendar_today,
                    onTap: () => _pickDate(tglPosyanduCtl),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildInput(
                    "Umur Anak (bulan)",
                    umurCtl,
                    readOnly: false,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Baris BB & TB
            Row(
              children: [
                Expanded(
                  child: _buildInput("Berat Badan (kg)", bbCtl, isNumber: true),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildInput(
                    "Tinggi Badan (cm)",
                    tbCtl,
                    isNumber: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // --- BAGIAN 3: KONDISI & VAKSIN ---
            const Text(
              "Kondisi Anak:",
              style: TextStyle(fontWeight: FontWeight.bold, color: mainBlue),
            ),
            Row(
              children: [
                _radioOption("Sehat"),
                const SizedBox(width: 20),
                _radioOption("Sakit"),
              ],
            ),
            const SizedBox(height: 10),

            const Text(
              "Vaksinasi:",
              style: TextStyle(fontWeight: FontWeight.bold, color: mainBlue),
            ),
            Wrap(
              // Pakai Wrap biar kalau kebanyakan turun ke bawah
              spacing: 10,
              children: [
                _checkboxOption(
                  "Hepatitis B",
                  isHepB,
                  (v) => setState(() => isHepB = v!),
                ),
                _checkboxOption(
                  "BCG",
                  isBCG,
                  (v) => setState(() => isBCG = v!),
                ),
                _checkboxOption(
                  "Polio",
                  isPolio,
                  (v) => setState(() => isPolio = v!),
                ),
                _checkboxOption(
                  "DPT",
                  isDPT,
                  (v) => setState(() => isDPT = v!),
                ),
                _checkboxOption(
                  "Campak",
                  isCampak,
                  (v) => setState(() => isCampak = v!),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // --- TOMBOL SIMPAN & BATAL ---
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainBlue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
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

  // --- WIDGETS HELPER ---

  // Dialog Pilih Data Anak dari Global Data
  void _showPilihAnakDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Pilih Data Anak"),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: globalDataAnak.length, // Ambil dari config.dart
            itemBuilder: (ctx, i) {
              final anak = globalDataAnak[i];
              return ListTile(
                leading: const Icon(Icons.face, color: mainBlue),
                title: Text(
                  anak['nama'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Tgl Lahir: ${anak['tgl_lahir']}"),
                onTap: () {
                  // Saat diklik, isi form otomatis
                  setState(() {
                    namaAnakCtl.text = anak['nama'];
                    nikAnakCtl.text = anak['nik'];
                    tglLahirCtl.text = anak['tgl_lahir'];

                    // --- HITUNG UMUR OTOMATIS ---
                    try {
                      DateTime lahir = DateTime.parse(anak['tgl_lahir']);
                      DateTime now = DateTime.now();
                      int selisihBulan =
                          (now.year - lahir.year) * 12 +
                          now.month -
                          lahir.month;
                      if (now.day < lahir.day) selisihBulan--;
                      umurCtl.text = selisihBulan.toString();
                    } catch (e) {
                      umurCtl.text = "0";
                    }
                    // ----------------------------
                  });
                  Navigator.pop(ctx);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Tutup", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // Input Field Custom
  Widget _buildInput(
    String label,
    TextEditingController ctrl, {
    bool readOnly = false,
    bool isNumber = false,
    IconData? icon,
    VoidCallback? onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: mainBlue,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: ctrl,
          readOnly: readOnly,
          onTap: onTap,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
            suffixIcon: icon != null ? Icon(icon, size: 18) : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
          ),
        ),
      ],
    );
  }

  // Radio Button
  Widget _radioOption(String value) {
    return Row(
      children: [
        Radio(
          value: value,
          groupValue: kondisi,
          onChanged: (v) => setState(() => kondisi = v.toString()),
          activeColor: mainBlue,
        ),
        Text(value),
      ],
    );
  }

  // Checkbox
  Widget _checkboxOption(String label, bool val, Function(bool?) onChange) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(value: val, onChanged: onChange, activeColor: mainBlue),
        Text(label),
      ],
    );
  }

  // Date Picker
  Future<void> _pickDate(TextEditingController ctrl) async {
    DateTime? p = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (p != null) {
      ctrl.text =
          "${p.day.toString().padLeft(2, '0')}-${p.month.toString().padLeft(2, '0')}-${p.year}";
    }
  }

  // --- LOGIKA SIMPAN DATA ---
  void _handleSave() {
    if (namaAnakCtl.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Nama Anak Wajib Diisi!")));
      return;
    }

    // Gabungkan checkbox vaksin jadi array list
    List<String> vaksinDipilih = [];
    if (isHepB) vaksinDipilih.add("Hepatitis B");
    if (isBCG) vaksinDipilih.add("BCG");
    if (isPolio) vaksinDipilih.add("Polio");
    if (isDPT) vaksinDipilih.add("DPT");
    if (isCampak) vaksinDipilih.add("Campak");

    final newData = {
      'nama_anak': namaAnakCtl.text,
      'tb': tbCtl.text,
      'bb': bbCtl.text,
      'umur': umurCtl.text,
      'tgl_posyandu': tglPosyanduCtl.text,
      'vaksin': vaksinDipilih.isEmpty ? ['-'] : vaksinDipilih,
      'kondisi': kondisi,
    };

    setState(() {
      if (widget.dataEdit == null) {
        // Mode Tambah
        globalDataPosyandu.add(newData);
      } else {
        // Mode Edit
        if (widget.indexEdit != null) {
          globalDataPosyandu[widget.indexEdit!] = newData;
        }
      }
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Data Berhasil Disimpan")));
    Navigator.pop(context, true); // Kembali ke tabel dan refresh
  }
}
