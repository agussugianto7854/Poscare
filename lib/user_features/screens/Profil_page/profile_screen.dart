// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import '../../core/colors.dart';
import '../../data/user_data.dart';
import 'edit_profile_screen.dart';
import '../Login_page/login_screen.dart'; // Buat navigasi logout

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  
  // Fungsi Logika Logout
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Column(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 50), // Ikon Tanda Seru
              SizedBox(height: 10),
              Text("Confirmation", style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          content: const Text(
            "Are you sure you want to logout?", 
            textAlign: TextAlign.center,
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            // Tombol CANCEL (Merah)
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(horizontal: 30),
              ),
              child: const Text("Cancel", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 10),
            // Tombol OK (Hijau)
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Tutup dialog
                // Pindah ke Login & Hapus semua history halaman sebelumnya
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(horizontal: 40),
              ),
              child: const Text("Ok", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Gak pake AppBar biasa, kita bikin custom header pink
      body: Column(
        children: [
          // 1. HEADER PROFILE (Warna Pink)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 30),
            decoration: const BoxDecoration(
              color: AppColors.primaryColor, // Pink Poscare
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                const Text(
                  "My Profile",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                // Avatar Bulat
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 50, color: Colors.grey),
                ),
                const SizedBox(height: 10),
                // Nama User (Dinamis dari Data)
                Text(
                  UserData.nama, // "Mevy Wardhana" / "Agus Sugianto"
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                // NIK Dummy
                const Text(
                  "3501010101010002",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // 2. MENU OPTIONS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                // Tombol EDIT PROFILE
                _buildMenuButton(
                  icon: Icons.edit,
                  text: "Edit Profile",
                  isLogout: false,
                  onTap: () {
                    // Pindah ke Edit Profile, trus pas balik refresh halaman (biar nama keganti)
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                    ).then((_) => setState(() {})); 
                  },
                ),
                
                const SizedBox(height: 15),

                // Tombol LOGOUT
                _buildMenuButton(
                  icon: Icons.logout,
                  text: "Logout",
                  isLogout: true, // Biar ikonnya ada kotak panah
                  onTap: _showLogoutDialog, // Munculin Dialog
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget Tombol Menu (Kotak Putih Shadow)
  Widget _buildMenuButton({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    required bool isLogout,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6F9), // Warna abu muda banget
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primaryColor, // Ikon background Pink
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            isLogout ? Icons.exit_to_app : icon, // Ikon beda dikit buat logout
            color: Colors.white, 
            size: 20
          ),
        ),
        title: Text(
          text,
          style: TextStyle(
            color: isLogout ? AppColors.primaryColor : Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: isLogout 
            ? null // Logout gak pake panah kanan
            : const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.primaryColor),
      ),
    );
  }
}