import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:kvote/pages/main_navigation.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDF0F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF574964),
        elevation: 0,
        title: const Text(
          'IZNation',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                const Spacer(flex: 4),

                // Logo
                CircleAvatar(
                  radius: 52,
                  backgroundImage: AssetImage('assets/izna_logo.jpg'),
                  backgroundColor: Colors.white,
                ),

                const SizedBox(height: 28),

                // Judul elegan
                ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                    colors: [Color(0xFF574964), Color(0xFF9F8383)],
                  ).createShader(bounds),
                  child: const Text(
                    'Vote for the Ultimate IZNA Anthem!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // ditimpa shader
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Subteks inspiratif
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.0),
                  child: Text(
                    '“Satu suara kecilmu bisa menjadi lagu besar mereka.”',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF777777),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Tombol Mulai
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF9F8383),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 16),
                    textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => MainNavigation()),
                    );
                  },
                  child: const Text('Mulai'),
                ),

                const Spacer(flex: 3),
              ],
            ),
          ),

          // Gambar member dengan efek blur top
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: 320,
                child: Image.asset(
                  'assets/foto12.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFFEDF0F5),
                        const Color(0xFFEDF0F5).withOpacity(0.0),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
