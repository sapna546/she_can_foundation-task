import 'package:flutter/material.dart';
import 'package:she_can_foundation/Announcements/announcement.dart';
import 'package:she_can_foundation/Dashboard/dashboardpage.dart';
import 'package:she_can_foundation/Leaderboard/leaderboardpage.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    DashboardPage(),
    LeaderboardPage(),
    AnnouncementsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E), // Dark background
      body: _pages[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: const Color(0xFF1C1C1E), // Dark background
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          backgroundColor: const Color(0xFF1C1C1E), // Matches theme
          selectedItemColor: const Color(0xFFFFC94D), // Gold color
          unselectedItemColor: Colors.white70, // Faded white
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: true,
          elevation: 8,
          onTap: (index) => setState(() => _currentIndex = index),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.leaderboard),
              label: 'Leaderboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.announcement),
              label: 'Announcements',
            ),
          ],
        ),
      ),
    );
  }
}
