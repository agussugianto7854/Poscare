import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Ambil UID User yang lagi login
    final user = FirebaseAuth.instance.currentUser;
    final uid = user?.uid;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false, // Ilangin tombol back
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo_poscare.jpeg', 
              height: 40,
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Poscare",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                Text(
                  "Healthcare at your doorstep",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 10,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            
            // ==========================================================
            // 🔥 KARTU SELAMAT DATANG (YANG KITA BIKIN DINAMIS) 🔥
            // ==========================================================
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Selamat Datang!",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 5),
                  
                  // --- INI BAGIAN SAKTI PEMANGGIL DATA ---
                  uid == null 
                    ? const Text("Hai! Tamu", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))
                    : StreamBuilder<DocumentSnapshot>(
                        stream: FirebaseFirestore.instance.collection('users').doc(uid).snapshots(),
                        builder: (context, snapshot) {
                          // 1. Kalau lagi loading
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Text("Memuat...", style: TextStyle(color: Colors.white70, fontSize: 20));
                          }
                          // 2. Kalau ada error / data gak ketemu
                          if (!snapshot.hasData || !snapshot.data!.exists) {
                            return const Text("Hai! User", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold));
                          }

                          // 3. AMBIL DATA NAMA DARI FIRESTORE
                          var userData = snapshot.data!.data() as Map<String, dynamic>;
                          String namaUser = userData['nama'] ?? 'Tanpa Nama';

                          return Text(
                            "Hai! $namaUser", // <--- NAMA ASLI MUNCUL DISINI
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        },
                      ),
                ],
              ),
            ),
            
            const SizedBox(height: 15),

            // ==========================================================
            // 🛑 KARTU JADWAL & DATA ANAK (MASIH DUMMY / STATIS) 🛑
            // ==========================================================
            
            // 2. KARTU JADWAL POSYANDU
            _buildCard(
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.calendar_today, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        "Jadwal Posyandu",
                        style: TextStyle(
                          color: Colors.white, 
                          fontSize: 16, 
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Selasa, 04 Juni 2024", 
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Jam Buka: 09:00  Jam Tutup: 12:00",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // 3. KARTU DATA ANAK
            Container(
              height: 150,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(20),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.graphic_eq, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        "Data Anak",
                        style: TextStyle(
                          color: Colors.white, 
                          fontSize: 16, 
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Center(
                    child: Text(
                      "Tidak ada data anak",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                  Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Bantuan
  Widget _buildCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: child,
    );
  }
}