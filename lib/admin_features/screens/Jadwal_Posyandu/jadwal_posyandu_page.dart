import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:poscare/admin_features/screens/config.dart'; // Pastikan path ini benar
import 'form_jadwal_posyandu_page.dart'; // Pastikan path ini benar

class HalamanJadwalPosyandu extends StatefulWidget {
  const HalamanJadwalPosyandu({super.key});

  @override
  State<HalamanJadwalPosyandu> createState() => _HalamanJadwalPosyanduState();
}

class _HalamanJadwalPosyanduState extends State<HalamanJadwalPosyandu> {
  // 1. Referensi ke Collection Firebase
  final CollectionReference _jadwalRef = FirebaseFirestore.instance.collection(
    'jadwal_posyandu',
  );

  // Navigasi ke Form (Tambah / Edit)
  void _navigateToForm({Map<String, dynamic>? dataEdit, String? docId}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        // Note: Kamu mungkin perlu sesuaikan 'FormJadwalPosyanduPage'
        // agar menerima docId bukan index integer biasa.
        builder: (context) => FormJadwalPosyanduPage(
          dataEdit: dataEdit,
          // Kita kirim docId (ID unik firebase) sebagai ganti index
          // Pastikan di FormJadwalPosyanduPage kamu ubah parameternya jadi String? docId
          indexEdit: docId != null
              ? 0
              : null, // (Trik sementara kalau form kamu masih maksa minta int)
          // Saran: Sebaiknya ubah FormJadwalPosyanduPage biar nerima parameter: String? documentId
        ),
      ),
    );
    // Tidak perlu setState di sini karena StreamBuilder otomatis update UI
  }

  // 2. Fungsi Delete Data dari Firebase
  void _deleteData(String docId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Jadwal"),
        content: const Text("Yakin mau hapus jadwal ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () async {
              // Eksekusi Hapus di Firebase
              await _jadwalRef.doc(docId).delete();
              if (mounted) Navigator.pop(context); // Tutup dialog

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Data berhasil dihapus")),
              );
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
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
          "Tabel Jadwal Posyandu",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tombol Tambah
            ElevatedButton.icon(
              onPressed: () => _navigateToForm(),
              style: ElevatedButton.styleFrom(
                backgroundColor: inputCyan,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.add, size: 16),
              label: const Text("Tambah Jadwal +"),
            ),
            const SizedBox(height: 20),

            // Tabel dengan StreamBuilder
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                // Mengambil data secara realtime
                stream: _jadwalRef
                    .orderBy('tanggal', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  // Cek Loading
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // Cek Error
                  if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  }

                  // Ambil Data
                  final data = snapshot.data?.docs ?? [];

                  if (data.isEmpty) {
                    return const Center(child: Text("Belum ada jadwal."));
                  }

                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SingleChildScrollView(
                      // Tambahan scroll vertical biar aman
                      scrollDirection: Axis.vertical,
                      child: DataTable(
                        headingRowColor: MaterialStateProperty.all(
                          Colors.white,
                        ),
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
                          DataColumn(label: Text("Jadwal Posyandu")),
                          DataColumn(label: Text("Jam Buka")),
                          DataColumn(label: Text("Jam Tutup")),
                          DataColumn(label: Text("Action")),
                        ],
                        // Generate baris tabel dari data Firebase
                        rows: List.generate(data.length, (index) {
                          // Ambil data dokumen per baris
                          final doc = data[index];
                          final item = doc.data() as Map<String, dynamic>;
                          final docId =
                              doc.id; // ID Unik dokumen buat edit/delete

                          return DataRow(
                            cells: [
                              DataCell(
                                Text(
                                  "${index + 1}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              DataCell(
                                Text(
                                  item['tanggal'] ?? '-',
                                  style: const TextStyle(color: mainBlue),
                                ),
                              ),
                              DataCell(
                                Text(
                                  item['jam_buka'] ?? '-',
                                  style: const TextStyle(color: mainBlue),
                                ),
                              ),
                              DataCell(
                                Text(
                                  item['jam_tutup'] ?? '-',
                                  style: const TextStyle(color: mainBlue),
                                ),
                              ),
                              DataCell(
                                Row(
                                  children: [
                                    // Tombol Edit
                                    InkWell(
                                      onTap: () => _navigateToForm(
                                        dataEdit: item,
                                        docId: docId, // Kirim ID dokumen
                                      ),
                                      child: Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: inputCyan,
                                          borderRadius: BorderRadius.circular(
                                            5,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.edit,
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    // Tombol Hapus
                                    InkWell(
                                      onTap: () => _deleteData(docId),
                                      child: Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius: BorderRadius.circular(
                                            5,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.delete,
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
