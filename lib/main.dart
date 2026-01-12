import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:poscare/user_features/screens/Login_page/login_screen.dart';
import 'package:poscare/admin_features/screens/config.dart';
// Note: Kalau kamu punya file firebase_options.dart, uncomment baris di bawah ini:
// import 'firebase_options.dart';

void main() async {
  // 1. Wajib ada ini kalau main() jadi async, buat mastiin Flutter siap dulu
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Ini TOMBOL STARTER-nya Firebase!
  // Tanpa ini, aplikasi ga bakal tau database-nya di mana.
  await Firebase.initializeApp(
    // Kalau kamu sudah run 'flutterfire configure' dan punya firebase_options.dart,
    // pakai baris di bawah ini biar lebih mantap:
    // options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Poscare+',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Sans',
        scaffoldBackgroundColor: Colors.white,
        inputDecorationTheme: InputDecorationTheme(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 15,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: mainBlue, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: mainBlue, width: 2),
          ),
        ),
      ),
      home: LoginScreen(),
    );
  }
}
