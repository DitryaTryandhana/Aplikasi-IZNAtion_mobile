import 'package:flutter/material.dart';
import 'package:kvote/pages/home/home_screen.dart';
import 'package:kvote/pages/vote/vote_screen.dart';
import 'package:kvote/pages/members/members_overview_screen.dart';
import 'package:kvote/pages/profile/user_profile_screen.dart';
import 'package:kvote/pages/vote/result_screen.dart';

class MainNavigation extends StatefulWidget {
  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomeScreen(onNavigateToVote: () => _onItemTapped(1),
        onNavigateToResult: _navigateToResults,
      ), // Navigasi ke Voting tab
      VoteScreen(onShowResults: _navigateToResults),        // Navigasi ke ResultScreen
      MembersOverviewScreen(),
      UserProfileScreen(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _navigateToResults() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          onTabSelected: _onItemTapped, // Kirim callback agar bisa kembali ke tab tertentu
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.how_to_vote),
            label: 'Voting',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'IZNA',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
