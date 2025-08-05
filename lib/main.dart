import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:she_can_foundation/Announcements/announcement.dart';

// Screens
import 'package:she_can_foundation/Dashboard/dashboardpage.dart';
import 'package:she_can_foundation/Leaderboard/leaderboardpage.dart';
import 'package:she_can_foundation/Announcements/announcement.dart';
import 'package:she_can_foundation/Navigation/navigator.dart';
import 'package:she_can_foundation/login/login.dart'; // ✅ Use external announcement file

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SheCan Foundation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[100],
        textTheme: GoogleFonts.poppinsTextTheme(),
        visualDensity: VisualDensity.adaptivePlatformDensity,
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}
