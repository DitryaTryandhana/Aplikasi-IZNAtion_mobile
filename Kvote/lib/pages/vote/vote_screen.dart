import 'package:flutter/material.dart';
import 'package:kvote/data/votes_data.dart';

class VoteScreen extends StatefulWidget {
  final VoidCallback? onShowResults;

  const VoteScreen({Key? key, this.onShowResults}) : super(key: key);

  @override
  _VoteScreenState createState() => _VoteScreenState();
}

class _VoteScreenState extends State<VoteScreen> {
  String? selectedSong;
  final List<String> songs = VotesData.votes.keys.toList();

  final Map<String, String> songImages = {
    'IZNA': 'assets/foto7.jpeg',
    'TIMEBOMB': 'assets/foto13.jpeg',
    'DRIP': 'assets/foto2.jpeg',
    'IWALY - izna Version': 'assets/foto10.jpeg',
    'FAKE IT': 'assets/foto15.jpeg',
    'SIGN': 'assets/foto18.jpeg',
  };

  void submitVote() {
    if (selectedSong != null) {
      setState(() {
        VotesData.votes[selectedSong!] = VotesData.votes[selectedSong!]! + 1;
      });
      widget.onShowResults?.call(); // Pindah tab ke ResultScreen
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDF0F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF574964),
        title: const Text(
          'Voting Lagu Favorit',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                itemCount: songs.length,
                itemBuilder: (context, index) {
                  final song = songs[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSong = song;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFBE6),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: selectedSong == song
                              ? const Color(0xFF574964)
                              : Colors.transparent,
                          width: 3,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(2, 2),
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(16)),
                              child: Image.asset(
                                songImages[song] ?? 'assets/placeholder.jpg',
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              song,
                              textAlign: TextAlign.center,
                              style:
                              const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Radio<String>(
                            value: song,
                            groupValue: selectedSong,
                            activeColor: const Color(0xFF574964),
                            onChanged: (value) {
                              setState(() {
                                selectedSong = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFDAB3),
                foregroundColor: Colors.black,
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                textStyle:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              onPressed: submitVote,
              child: const Text('Submit Vote'),
            ),
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }
}