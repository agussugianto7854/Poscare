import 'package:flutter/material.dart';

const Color mainBlue = Color(0xFF0085FF);

class UbahSandiPage extends StatefulWidget {
  const UbahSandiPage({super.key});

  @override
  State<UbahSandiPage> createState() => _UbahSandiPageState();
}

class _UbahSandiPageState extends State<UbahSandiPage> {
  // Controller Text
  final TextEditingController _passCtrl = TextEditingController();
  final TextEditingController _confirmPassCtrl = TextEditingController();

  // State untuk Mata (Show/Hide Password)
  bool _isObscure1 = true;
  bool _isObscure2 = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Ubah Kata Sandi Baru",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: mainBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 30),

            // --- 1. ILUSTRASI ---
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.lock_reset, // Icon Reset Password
                size: 60,
                color: mainBlue,
              ),
            ),
            const SizedBox(height: 30),

            // --- 2. TEKS INSTRUKSI ---
            const Text(
              "Silahkan masukan password baru\nanda",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: mainBlue,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 30),

            // --- 3. INPUT PASSWORD BARU ---
            _buildPasswordField("Password", _passCtrl, _isObscure1, (val) {
              setState(() => _isObscure1 = val);
            }),
            const SizedBox(height: 20),

            // --- 4. INPUT KONFIRMASI PASSWORD ---
            _buildPasswordField(
              "Konfirmasi Password",
              _confirmPassCtrl,
              _isObscure2,
              (val) {
                setState(() => _isObscure2 = val);
              },
            ),
            const SizedBox(height: 40),

            // --- 5. TOMBOL SIMPAN ---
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
                  // Tampilkan Notifikasi Sukses
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Password berhasil diubah! Silahkan Login.",
                      ),
                    ),
                  );
                  // Kembali ke halaman Login (Pop sampai awal)
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text(
                  "Simpan",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Helper biar kodingan rapi (Input Password + Mata)
  Widget _buildPasswordField(
    String label,
    TextEditingController ctrl,
    bool isObscure,
    Function(bool) onToggle,
  ) {
    return TextField(
      controller: ctrl,
      obscureText: isObscure,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: mainBlue),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: mainBlue, width: 2),
        ),
        // Tombol Mata
        suffixIcon: IconButton(
          icon: Icon(
            isObscure ? Icons.visibility_off : Icons.visibility,
            color: mainBlue,
          ),
          onPressed: () => onToggle(!isObscure),
        ),
      ),
    );
  }
}
