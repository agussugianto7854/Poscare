import 'package:flutter/material.dart';
import 'dart:math';

// --- IMPORT ---
// Pastikan ini mengarah ke file Login kamu.
// Jika file login kamu ada di folder 'screens/Halaman_Login/login_page.dart', sesuaikan path-nya.
// Di sini saya asumsikan file-nya masih di path lama atau kamu sudah update isinya.

import 'package:poscare/admin_features/screens/Jadwal_Posyandu/jadwal_posyandu_page.dart';
import 'package:poscare/admin_features/screens/config.dart';
import 'package:poscare/admin_features/screens/Data_Anak/data_anak_page.dart';
import 'package:poscare/admin_features/screens/Data_Orangtua/data_orangtua_page.dart';
import 'package:poscare/admin_features/screens/Data_Imunisasi/data_imunisasi_page.dart';
import 'package:poscare/admin_features/screens/Edukasi/edukasi_page.dart';
import 'package:poscare/admin_features/screens/Data_Posyandu/data_posyandu_page.dart';
import 'package:poscare/admin_features/screens/Cetak_Laporan/cetak_laporan_page.dart';
import 'package:poscare/admin_features/screens/Pengaturan_Akun/pengaturan_akun_page.dart';
import 'package:poscare/user_features/screens/Login_page/login_screen.dart';

class DashboardAdminPage extends StatelessWidget {
  final String namaUser;
  const DashboardAdminPage({super.key, required this.namaUser});

  @override
  Widget build(BuildContext context) {
    // --- 1. HITUNG DATA SECARA OTOMATIS (LOGIC) ---

    int totalAnak = globalDataAnak.length;
    int anakLaki = globalDataAnak
        .where((item) => item['jk'] == 'Laki-laki')
        .length;
    int anakPerempuan = globalDataAnak
        .where((item) => item['jk'] == 'Perempuan')
        .length;

    double persentaseLaki = totalAnak == 0 ? 0 : anakLaki / totalAnak;
    int totalOrangTua = globalDataOrangTua.length;
    double persentaseOrangTua = 1.0;

    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            // --- PERBAIKAN DI SINI ---
            // Mengganti LoginUser() menjadi LoginScreen()
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => LoginScreen()),
            ),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      drawer: const Drawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Selamat Datang, $namaUser",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // --- 2. DIAGRAM DINAMIS ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _chartSection(
                  "Diagram Gender Anak",
                  persentaseLaki,
                  chartTeal,
                  chartYellow,
                ),
                _chartSection(
                  "Diagram Data Orang Tua",
                  persentaseOrangTua,
                  mainBlue,
                  Colors.grey,
                ),
              ],
            ),
            const SizedBox(height: 20),

            // --- 3. KARTU STATISTIK ---
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.1,
              children: [
                _statCard(
                  totalAnak.toString(),
                  "Total Data Anak",
                  Icons.person_outline,
                ),
                _statCard(anakLaki.toString(), "Anak Laki-laki", Icons.male),
                _statCard(
                  anakPerempuan.toString(),
                  "Anak Perempuan",
                  Icons.female,
                ),
                _statCard(
                  totalOrangTua.toString(),
                  "Total Orang Tua",
                  Icons.people_outline,
                ),
              ],
            ),
            const SizedBox(height: 25),

            // --- MENU PINTASAN ---
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Menu Pintasan",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 15),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                _menuBtn(context, "Data Anak", const HalamanDataAnak()),
                _menuBtn(
                  context,
                  "Data Orang\nTua",
                  const HalamanDataOrangTua(),
                ),
                _menuBtn(
                  context,
                  "Data\nImunisasi",
                  const HalamanDataImunisasi(),
                ),
                _menuBtn(
                  context,
                  "Jadwal\nImunisasi",
                  const HalamanJadwalPosyandu(),
                ),
                _menuBtn(context, "Edukasi", const HalamanEdukasi()),
                _menuBtn(
                  context,
                  "Data\nPosyandu",
                  const HalamanDataPosyandu(),
                ),
                _menuBtn(
                  context,
                  "Cetak\nLaporan",
                  const HalamanCetakLaporan(),
                ),
                _menuBtn(
                  context,
                  "Pengaturan\nAkun",
                  const HalamanPengaturanAkun(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET HELPER ---
  Widget _chartSection(String title, double percent, Color c1, Color c2) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 80,
          width: 80,
          child: CustomPaint(
            painter: PieChartPainter(
              percentage: percent,
              color1: c1,
              color2: c2,
            ),
          ),
        ),
        const SizedBox(height: 10),
        if (title.contains("Gender")) ...[
          _legendItem(c1, "Laki-laki"),
          const SizedBox(height: 2),
          _legendItem(c2, "Perempuan"),
        ] else ...[
          _legendItem(c1, "Total Data"),
        ],
      ],
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _statCard(String num, String label, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: mainBlue,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(2, 2)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.black, size: 35),
          const SizedBox(height: 5),
          Text(
            num,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuBtn(BuildContext context, String label, Widget page) {
    return InkWell(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (c) => page)),
      child: Container(
        decoration: BoxDecoration(
          color: mainBlue,
          borderRadius: BorderRadius.circular(15),
        ),
        alignment: Alignment.center,
        padding: const EdgeInsets.all(5),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}

class PieChartPainter extends CustomPainter {
  final double percentage;
  final Color color1;
  final Color color2;
  PieChartPainter({
    required this.percentage,
    required this.color1,
    required this.color2,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    paint.color = color2;
    canvas.drawCircle(center, radius, paint);
    paint.color = color1;
    double sweepAngle = 2 * pi * percentage;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      sweepAngle,
      true,
      paint,
    );
    paint.color = Colors.black;
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 1.0;
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
