import 'package:flutter/material.dart';
import '../../core/colors.dart'; // Warna Pink kita
import '../../data/user_data.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Controller buat nangkep inputan text
  final TextEditingController _kkController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nikController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _tempatLahirController = TextEditingController();
  final TextEditingController _tanggalLahirController = TextEditingController();
  final TextEditingController _nikAyahController = TextEditingController();
  final TextEditingController _namaAyahController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _teleponController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Variabel buat Dropdown & Password
  String? _selectedGolDarah;
  bool _isPasswordVisible = false;

  // List pilihan Golongan Darah
  final List<String> _golDarahOptions = ['A', 'B', 'AB', 'O'];

  // Fungsi buat munculin Kalender
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000), // Default tahun 2000 biar gampang
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        // Biar kalendernya juga Pink
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor, 
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        // Format tanggal sederhana: YYYY-MM-DD
        _tanggalLahirController.text = "${picked.year}-${picked.month}-${picked.day}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primaryColor), // Panah back warna pink
        title: const Text(
          "Registrasi",
          style: TextStyle(
            color: AppColors.primaryColor, 
            fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Nomor KK (Maks 16 digit)
            _buildLabel("Nomor Kartu Keluarga"),
            _buildTextField(
              controller: _kkController, 
              hint: "", 
              maxLength: 16,
              keyboardType: TextInputType.number
            ),

            // 2. Email
            _buildLabel("Email"),
            _buildTextField(controller: _emailController, hint: "", keyboardType: TextInputType.emailAddress),

            // 3. NIK (Maks 16 digit)
            _buildLabel("NIK"),
            _buildTextField(
              controller: _nikController, 
              hint: "", 
              maxLength: 16,
              keyboardType: TextInputType.number
            ),

            // 4. Nama
            _buildLabel("Nama"),
            _buildTextField(controller: _namaController, hint: ""),

            // 5. Tempat & Tanggal Lahir (Sebaaris)
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("Tempat Lahir"),
                      _buildTextField(controller: _tempatLahirController, hint: ""),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("Tanggal Lahir"),
                      TextField(
                        controller: _tanggalLahirController,
                        readOnly: true, // Gak bisa diketik manual, harus klik
                        onTap: () => _selectDate(context),
                        decoration: InputDecoration(
                          hintText: "YYYY-MM-DD",
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(color: AppColors.primaryColor),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16), // Spasi bawah manual karena gak pake _buildTextField
                    ],
                  ),
                ),
              ],
            ),

            // 6. Golongan Darah (Dropdown)
            _buildLabel("Golongan Darah"),
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedGolDarah,
                  hint: const Text("Pilih Golongan Darah"),
                  isExpanded: true,
                  icon: const Icon(Icons.arrow_drop_down, color: AppColors.primaryColor),
                  items: _golDarahOptions.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      _selectedGolDarah = newValue;
                    });
                  },
                ),
              ),
            ),

            // 7. NIK Ayah (Maks 16)
            _buildLabel("NIK Ayah"),
            _buildTextField(
              controller: _nikAyahController, 
              hint: "", 
              maxLength: 16,
              keyboardType: TextInputType.number
            ),

            // 8. Nama Ayah
            _buildLabel("Nama Ayah"),
            _buildTextField(controller: _namaAyahController, hint: ""),

            // 9. Alamat
            _buildLabel("Alamat"),
            _buildTextField(controller: _alamatController, hint: ""),

            // 10. Telepon
            _buildLabel("Telepon"),
            _buildTextField(controller: _teleponController, hint: "", keyboardType: TextInputType.phone),

            // 11. Password
            _buildLabel("Password"),
            TextField(
              controller: _passwordController,
              obscureText: !_isPasswordVisible,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppColors.primaryColor),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    color: AppColors.primaryColor,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 12. Tombol REGISTER
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // 1. Validasi sederhana (Mastiin gak kosong)
                  if (_namaController.text.isEmpty || 
                      _emailController.text.isEmpty || 
                      _passwordController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Mohon lengkapi Nama, Email, dan Password!")),
                    );
                    return;
                  }

                  // 2. SIMPAN DATA ke memori sementara
                  UserData.nama = _namaController.text;
                  UserData.email = _emailController.text;
                  UserData.password = _passwordController.text;

                  // 3. Kasih notif sukses
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Registrasi Berhasil! Silakan Login."),
                      backgroundColor: Colors.green,
                    ),
                  );

                  // 4. Balik ke Login
                  Navigator.pop(context); 
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "REGISTER",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- Widget Bantuan Biar Kodingan Gak Kepanjangan ---
  
  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.primaryColor, // Label warna Pink juga biar konsisten
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    int? maxLength,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextField(
        controller: controller,
        maxLength: maxLength,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          counterText: maxLength != null ? null : "", // Sembunyikan counter kalau gak ada limit
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primaryColor),
          ),
        ),
      ),
    );
  }
}