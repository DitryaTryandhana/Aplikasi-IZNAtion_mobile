import 'package:flutter/material.dart';
import 'package:kvote/data/votes_data.dart';

class RiwayatVotingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final votes = VotesData.votes;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Riwayat Voting',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xFF574964),
        elevation: 0,
      ),
      body: votes.values.every((vote) => vote == 0)
          ? Center(
        child: Text(
          'Belum ada riwayat voting.',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[700],
          ),
        ),
      )
          : ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: votes.entries.where((e) => e.value > 0).length,
        itemBuilder: (context, index) {
          final filteredVotes = votes.entries
              .where((entry) => entry.value > 0)
              .toList();
          final entry = filteredVotes[index];

          return Card(
            margin: EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(
                  vertical: 12, horizontal: 20),
              leading: CircleAvatar(
                backgroundColor: Color(0xFF574964),
                child: Icon(Icons.how_to_vote, color: Colors.white),
              ),
              title: Text(
                entry.key,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                'Jumlah suara',
                style: TextStyle(
                  color: Colors.grey[600],
                ),
              ),
              trailing: Text(
                '${entry.value} suara',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF574964),
                  fontSize: 16,
                ),
              ),
            ),
          );
        },
      ),
      backgroundColor: Color(0xFFF8F1F9),
    );
  }
}
