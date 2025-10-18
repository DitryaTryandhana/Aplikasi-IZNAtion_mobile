import 'package:flutter/material.dart';
import 'package:kvote/pages/members/member_detail_screen.dart';
import 'package:kvote/data/member_data.dart';

class MembersOverviewScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDF0F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF574964),
        title: const Text(
          'IZNA',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Cover dan logo
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // Foto sampul
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/foto7.jpeg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Logo IZNA
                Positioned(
                  bottom: -40,
                  child: CircleAvatar(
                    radius: 52,
                    backgroundColor: const Color(0xFFEDF0F5),
                    child: CircleAvatar(
                      radius: 48,
                      backgroundImage: AssetImage('assets/izna_logo.jpg'),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 50),

            // Deskripsi dan daftar member
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tentang IZNA',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'IZNA (이즈나), yang debut pada 25 November 2024, adalah girl group beranggotakan tujuh orang yang terbentuk melalui program survival Mnet, I-Land 2: N/a. Di bawah naungan WakeOne Entertainment, namun dengan produksi musik debut dari Teddy Park di The Black Label, IZNA menarik perhatian sejak sebelum debut mereka.',
                    style: TextStyle(fontSize: 15, height: 1.5),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Nama IZNA sendiri memiliki makna mendalam, berasal dari frasa "Anytime, anywhere, anything is me," yang mencerminkan kepercayaan diri dan kemampuan mereka untuk menjadi apa saja.',
                    style: TextStyle(fontSize: 15, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Daftar Member',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),

            // List Member scroll horizontal
            Container(
              height: 150,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: members.length,
                itemBuilder: (context, index) {
                  final member = members[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              MemberDetailScreen(member: member),
                        ),
                      );
                    },
                    child: Container(
                      width: 90,
                      margin: const EdgeInsets.only(right: 14),
                      child: Column(
                        children: [
                          Hero(
                            tag: member['name']!,
                            child: Material(
                              elevation: 5,
                              shape: const CircleBorder(),
                              child: CircleAvatar(
                                radius: 40,
                                backgroundImage:
                                AssetImage(member['image']!),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            member['name']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
