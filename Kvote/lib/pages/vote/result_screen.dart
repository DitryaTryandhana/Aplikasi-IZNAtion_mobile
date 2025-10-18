import 'package:flutter/material.dart';
import 'package:kvote/data/votes_data.dart';

class ResultScreen extends StatelessWidget {
  final void Function(int)? onTabSelected;

  const ResultScreen({Key? key, this.onTabSelected}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<MapEntry<String, int>> sortedVotes = VotesData.votes.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    int maxVote = sortedVotes.isNotEmpty ? sortedVotes.first.value : 1;

    return Scaffold(
      backgroundColor: Color(0xFFEDF0F5),
      appBar: AppBar(
        backgroundColor: Color(0xFF574964),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
            onTabSelected?.call(0);
          },
        ),
        title: Text('Hasil Voting',
            style: TextStyle(color: Colors.white,
                fontWeight: FontWeight.bold)
        ),
      ),
      body: sortedVotes.isEmpty
          ? Center(
        child: Text(
          'Belum ada voting 😔',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: sortedVotes.length,
              itemBuilder: (context, index) {
                final song = sortedVotes[index].key;
                final votes = sortedVotes[index].value;
                final isFirstPlace = index == 0;

                return Card(
                  color: isFirstPlace ? Color(0xFFC8AAAA) : Color(0xFFD1C1C1),
                  elevation: isFirstPlace ? 6 : 2,
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundColor: Color(0xFF574964),
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                song,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            Text(
                              '$votes vote',
                              style: TextStyle(
                                color: Colors.black87,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: maxVote > 0 ? votes / maxVote : 0,
                            backgroundColor: Colors.white,
                            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF574964)),
                            minHeight: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF574964),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.pop(context);
                onTabSelected?.call(0);
              },
              child: Text('Kembali ke Beranda'),
            ),
          ),
          SizedBox(height: 100),
        ],
      ),
    );
  }
}
