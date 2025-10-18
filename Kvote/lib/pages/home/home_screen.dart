import 'package:flutter/material.dart';
import 'dart:math';
import 'package:kvote/pages/members/member_detail_screen.dart';
import 'package:kvote/data/member_data.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onNavigateToVote, onNavigateToResult;

  HomeScreen({this.onNavigateToVote, this.onNavigateToResult});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Map<String, String> randomMember;
  late String randomQuote;

  final List<String> quotes = [
    '“Satu langkah kecil hari ini, mimpi besar esok hari.”',
    '“Cahaya tak pernah berhenti bersinar, begitu juga kamu.”',
    '“Percaya pada proses, kamu sedang tumbuh menjadi luar biasa.”',
    '“Teruslah bersinar, bahkan ketika dunia sedang gelap.”',
    '“Semangat hari ini menentukan kilau masa depanmu.”',
  ];

  @override
  void initState() {
    super.initState();
    randomMember = members[Random().nextInt(members.length)];
    randomQuote = quotes[Random().nextInt(quotes.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEDF0F5),
      appBar: AppBar(
        backgroundColor: Color(0xFF574964),
        title: Text(
          'IZNation Home',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Banner
            Container(
              height: 180,
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: AssetImage('assets/banner.jpeg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Quote utama
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                '"Karena setiap cinta darimu adalah kekuatan untuk mereka bersinar."',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  fontSize: 16,
                  color: Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: 12),

            // Section Kenali Member
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Kenali Member IZNA',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 8),

            // Horizontal scroll member
            Container(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: members.length,
                itemBuilder: (context, index) {
                  final member = members[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MemberDetailScreen(member: member),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.only(right: 20),
                      child: Column(
                        children: [
                          Hero(
                            tag: member['name']!,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 6,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: CircleAvatar(
                                radius: 45,
                                backgroundImage: AssetImage(member['image']!),
                              ),
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            member['name']!,
                            style: TextStyle(fontSize: 14),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            // Kartu Member of the Day
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Card(
                color: Color(0xFFFFF1E6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 45,
                        backgroundImage: AssetImage(randomMember['image']!),
                      ),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Member of the Day",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16)),
                            const Divider(),
                            Text(
                              randomMember['name']!,
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            Text(
                              randomQuote,
                              style: TextStyle(
                                  fontSize: 14,
                                  fontStyle: FontStyle.italic,
                                  color: Colors.black54),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 16),

            // Tombol Voting Lagu
            Center(
              child: ElevatedButton(
                onPressed: widget.onNavigateToVote,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF574964),
                  padding: EdgeInsets.symmetric(horizontal: 78, vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 4,
                ),
                child: Text(
                  'Ayo Pilih Lagu Favoritmu',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            SizedBox(height: 12),

            // Tombol Lihat Hasil
            Center(
              child: ElevatedButton(
                onPressed: widget.onNavigateToResult,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF9F8383),
                  padding: EdgeInsets.symmetric(horizontal: 105, vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 4,
                ),
                child: Text(
                  'Lihat Hasil Voting',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
