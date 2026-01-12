// lib/screens/edit_profile_screen.dart
import 'package:flutter/material.dart';
import '../../core/colors.dart';
import '../../data/user_data.dart'; // Import data user

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // Controller buat field yang BISA DIEDIT (Ada kotaknya di desain)
  late TextEditingController _namaIbuController;
  late TextEditingController _namaAyahController;
  late TextEditingController _alamatController;
  late TextEditingController _teleponController;

  @override
  void initState() {
    super.initState();
    // Isi awal dengan data dari UserData
    _namaIbuController = TextEditingController(text: UserData.nama); 
    _namaAyahController = TextEditingController(text: "Yanuar Ardhika Rahmadhani");
    _alamatController = TextEditingController(text: "Koncer Kidul, Bondowoso Jawa Timur");
    _teleponController = TextEditingController(text: "085933648537");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor, // Pink Poscare
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Edit Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. FORM EDITABLE (Ada Border)
            _buildEditableField("Nama Ibu", _namaIbuController),
            
            // 2. READ ONLY DATA (Gak ada border / Teks doang)
            _buildReadOnlyField("Tempat Lahir", "Banyuwangi"),
            _buildReadOnlyField("Tanggal Lahir", "1990-10-05"),
            _buildReadOnlyField("Golongan Darah Ibu", "AB"),
            _buildReadOnlyField("NIK Ayah", "3201010101010005"),

            // 3. FORM EDITABLE LAGI
            _buildEditableField("Nama Ayah", _namaAyahController),
            _buildEditableField("Alamat", _alamatController),
            _buildEditableField("Nomor Telepon", _teleponController),

            // 4. READ ONLY EMAIL
            _buildReadOnlyField("Email Orang Tua", UserData.email),

            const SizedBox(height: 30),

            // 5. TOMBOL SIMPAN
            ElevatedButton(
              onPressed: () {
                // Update Data Sementara
                setState(() {
                  UserData.nama = _namaIbuController.text;
                });
                
                // Balik ke Profile & Kasih Notif
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Data Berhasil Disimpan!")),
                );
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                "Simpan",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Input Yang BISA DIEDIT (Pake Border)
  Widget _buildEditableField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label nempel di border (Custom Style ala desain)
          Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 10),
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: AppColors.primaryColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: AppColors.primaryColor, width: 2),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 12,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  color: Colors.white, // Latar putih biar nutupin garis border
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12, 
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Widget Data Yang Cuma BISA DIBACA (Gak ada border)
  Widget _buildReadOnlyField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.primaryColor)),
          const SizedBox(height: 5),
          Text(
            value, 
            style: const TextStyle(
              fontSize: 16, 
              color: Colors.grey, // Warna abu biar keliatan gak aktif
              fontWeight: FontWeight.w500
            )
          ),
          const Divider(color: Colors.grey), // Garis bawah tipis
        ],
      ),
    );
  }
}