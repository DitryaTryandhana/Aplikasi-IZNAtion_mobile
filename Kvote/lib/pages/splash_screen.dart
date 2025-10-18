import 'package:flutter/material.dart';
import 'package:kvote/pages/getstarted_page.dart';

// Widget untuk halaman SplashScreen
class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Setelah delay 2 detik, navigasi otomatis ke HomeScreen
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => GetStartedPage()),
      );
    });

    return Scaffold(
      backgroundColor: Color(0xFF574964), // Warna latar belakang ungu tua
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Widget Container untuk menampilkan logo bulat (lingkaran)
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle, // Membuat bentuk bulat
                color: Colors.white,
                image: DecorationImage(
                  image: AssetImage('assets/izna_logo.jpg'), // Gambar logo dari assets
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 24), // Memberi jarak/spasi antara logo dan tulisan
            // Teks judul aplikasi "IZNation"
            Text(
              'IZNation',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2, // Memberikan jarak antar huruf
              ),
            ),
          ],
        ),
      ),
    );
  }
}
