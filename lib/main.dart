import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan tulisan "DEBUG" di pojok
      title: 'Jejak Banyuwangi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Poppins', // Pastikan kamu pakai font yang sesuai Figma
      ),
      home: const SplashScreen(), // Halaman pertama yang dibuka
    );
  }
}