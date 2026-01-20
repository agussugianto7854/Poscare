import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// Import halaman Login & Config warna
import 'package:poscare/user_features/screens/Login_page/login_screen.dart';
import 'package:poscare/admin_features/screens/config.dart';

void main() async {
  // 1. Kunci Utama: Pastikan Engine Flutter siap sebelum panggil Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Colok Kabel ke Firebase
  // Karena lu pake file google-services.json (Manual), cukup panggil ini aja.
  await Firebase.initializeApp();

  // 3. Jalankan Aplikasi
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Ilangin pita 'Debug' di pojok
      title: 'Poscare+',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Sans', // Pastikan font ini ada, kalo ga ada dia bakal default ke Roboto
        scaffoldBackgroundColor: Colors.white,
        
        // Setup Tema Input (Biar seragam se-aplikasi)
        inputDecorationTheme: InputDecorationTheme(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 15,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: mainBlue, width: 1), // Pake warna dari config
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: mainBlue, width: 2),
          ),
        ),
      ),
      // Halaman pertama yang dibuka: LOGIN
      home: const LoginScreen(),
    );
  }
}