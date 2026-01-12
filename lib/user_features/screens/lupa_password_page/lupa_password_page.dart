import 'package:flutter/material.dart';
import 'ubah_sandi_page.dart'; // Import halaman selanjutnya

// Warna Utama (Sesuai tema project kamu)
const Color mainBlue = Color(0xFF0085FF);

class LupaPasswordPage extends StatefulWidget {
  const LupaPasswordPage({super.key});

  @override
  State<LupaPasswordPage> createState() => _LupaPasswordPageState();
}

class _LupaPasswordPageState extends State<LupaPasswordPage> {
  final TextEditingController _emailCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Lupa Password",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),

            // --- 1. ILUSTRASI GAMBAR/ICON ---
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: Colors.blue[50], // Background bulat muda
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.mark_email_read_outlined, // Icon Amplop
                size: 60,
                color: mainBlue,
              ),
            ),
            const SizedBox(height: 30),

            // --- 2. TEKS INSTRUKSI ---
            const Text(
              "Silahkan masukkan email Anda untuk\nmelakukan verifikasi",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: mainBlue,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 30),

            // --- 3. INPUT EMAIL ---
            TextField(
              controller: _emailCtrl,
              decoration: InputDecoration(
                labelText: "Email",
                labelStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: mainBlue),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: mainBlue, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // --- 4. TOMBOL VERIFIKASI ---
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  // Pindah ke Halaman Ubah Sandi
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (c) => const UbahSandiPage()),
                  );
                },
                child: const Text(
                  "Verifikasi",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // --- 5. TOMBOL CANCEL ---
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: mainBlue),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => Navigator.pop(context), // Kembali ke Login
                child: const Text(
                  "Cancel",
                  style: TextStyle(color: mainBlue, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
