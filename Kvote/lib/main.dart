import 'package:flutter/material.dart';
import 'package:kvote/pages/main_navigation.dart';
import 'pages/splash_screen.dart';
import 'package:kvote/pages/profile/riwayat_voting_screen.dart';

// Fungsi utama untuk menjalankan aplikasi
void main() {
  runApp(KVoteApp());
}

// Widget utama dari aplikasi IZNA-Vote
class KVoteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Judul aplikasi
      title: 'IZNation',
      // Tema utama aplikasi menggunakan warna ungu
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      // Halaman pertama yang ditampilkan saat aplikasi dibuka (SplashScreen)
      home: SplashScreen(),
      // Menghilangkan banner "debug" di pojok kanan atas
      debugShowCheckedModeBanner: false,

      routes: {
        '/riwayat': (context) => RiwayatVotingScreen(), // Route untuk tombol "Riwayat Voting"
      },

    );
  }
}
