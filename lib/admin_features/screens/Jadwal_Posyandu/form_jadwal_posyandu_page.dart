import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:poscare/admin_features/screens/config.dart'; // Pastikan path benar

class FormJadwalPosyanduPage extends StatefulWidget {
  final Map<String, dynamic>? dataEdit;
  final String? docId;
  // indexEdit sudah tidak dipakai, tapi dibiarkan biar gak error di file lain yg manggil
  final int? indexEdit;

  const FormJadwalPosyanduPage({
    super.key,
    this.dataEdit,
    this.docId,
    this.indexEdit,
  });

  @override
  State<FormJadwalPosyanduPage> createState() => _FormJadwalPosyanduPageState();
}

class _FormJadwalPosyanduPageState extends State<FormJadwalPosyanduPage> {
  late TextEditingController tglCtl;
  late TextEditingController jamBukaCtl;
  late TextEditingController jamTutupCtl;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    tglCtl = TextEditingController(text: widget.dataEdit?['tanggal']);
    jamBukaCtl = TextEditingController(text: widget.dataEdit?['jam_buka']);
    jamTutupCtl = TextEditingController(text: widget.dataEdit?['jam_tutup']);
  }

  @override
  void dispose() {
    tglCtl.dispose();
    jamBukaCtl.dispose();
    jamTutupCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.dataEdit == null ? "Tambah Jadwal" : "Edit Jadwal",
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
            _buildLabelInput(
              "Tanggal Posyandu",
              TextField(
                controller: tglCtl,
                readOnly: true,
                decoration: const InputDecoration(
                  hintText: "hh/bb/tttt",
                  suffixIcon: Icon(Icons.calendar_today, size: 20),
                ),
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (picked != null) {
                    setState(() {
                      tglCtl.text =
                          "${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}";
                    });
                  }
                },
              ),
            ),
            const SizedBox(height: 15),
            _buildLabelInput(
              "Jam Buka",
              TextField(
                controller: jamBukaCtl,
                readOnly: true,
                decoration: const InputDecoration(
                  hintText: "--.--",
                  suffixIcon: Icon(Icons.access_time, size: 20),
                ),
                onTap: () => _pickTime(jamBukaCtl),
              ),
            ),
            const SizedBox(height: 15),
            _buildLabelInput(
              "Jam Selesai",
              TextField(
                controller: jamTutupCtl,
                readOnly: true,
                decoration: const InputDecoration(
                  hintText: "--.--",
                  suffixIcon: Icon(Icons.access_time, size: 20),
                ),
                onTap: () => _pickTime(jamTutupCtl),
              ),
            ),
            const SizedBox(height: 30),

            // Logic Tombol dengan Loading State
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: mainBlue),
                  onPressed: _isLoading ? null : _handleSave,
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          "Simpan",
                          style: TextStyle(color: Colors.white),
                        ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                  ),
                  onPressed: _isLoading ? null : () => Navigator.pop(context),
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

  Future<void> _pickTime(TextEditingController controller) async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        controller.text =
            "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
      });
    }
  }

  // --- LOGIC SIMPAN KE FIREBASE (DENGAN CCTV DEBUG) ---
  Future<void> _handleSave() async {
    print("--- 🟢 TOMBOL SIMPAN DITEKAN ---"); // CCTV 1

    // 1. Validasi Input
    if (tglCtl.text.isEmpty || jamBukaCtl.text.isEmpty) {
      print("--- 🔴 DATA TIDAK LENGKAP ---"); // CCTV 2
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Lengkapi data!")));
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Siapkan Data
      final newData = {
        'tanggal': tglCtl.text,
        'jam_buka': jamBukaCtl.text,
        'jam_tutup': jamTutupCtl.text,
        'created_at': FieldValue.serverTimestamp(),
      };

      print("--- 🟡 DATA YANG AKAN DIKIRIM: $newData"); // CCTV 3

      // 3. Cek Mode: Tambah Baru atau Edit?
      if (widget.docId == null) {
        print("--- 🔵 MODE: TAMBAH DATA BARU ---");
        await FirebaseFirestore.instance
            .collection('jadwal_posyandu')
            .add(newData);
        print("--- ✅ SUKSES NAMBAH DATA! ---");
      } else {
        print("--- 🔵 MODE: EDIT DATA (ID: ${widget.docId}) ---");
        await FirebaseFirestore.instance
            .collection('jadwal_posyandu')
            .doc(widget.docId)
            .update(newData);
        print("--- ✅ SUKSES UPDATE DATA! ---");
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Berhasil disimpan!")));
      }
    } catch (e) {
      // 5. Error Handling
      print("--- 🔥 ERROR FATAL: $e ---"); // CCTV 4 (PENTING!)

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Gagal menyimpan: $e")));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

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
