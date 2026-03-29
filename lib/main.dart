import 'package:flutter/material.dart';
import 'package:assigment2/homeScreen.dart';


// ============================================================
// main.dart — yeh poore app ka starting point hai
// Sirf app launch karta hai, koi screen nahi banata
// ============================================================

void main() {
  runApp(const PathFinderApp());
}

// ============================================================
// PathFinderApp — yeh root widget hai
// MaterialApp = app ka overall container
// Theme, colors, aur starting screen yahan define hoti hai
// ============================================================
class PathFinderApp extends StatelessWidget {
  const PathFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PathFinder',
      debugShowCheckedModeBanner: false,

      // -------------------------------------------------------
      // Theme — Teal + Deep Navy + Coral color combo
      // Yeh colors poori app mein default rahenge
      // -------------------------------------------------------
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F9D87),   // Teal — primary color
          primary:   const Color(0xFF0F9D87),   // Teal
          secondary: const Color(0xFF0A2342),   // Deep Navy
          surface:   const Color(0xFFF4F7F9),   // Light grey background
        ),
        useMaterial3: true,

        // AppBar ka global theme
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F9D87),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),

      // App yahan se start hogi — HomeScreen
      home: const HomeScreen(),
    );
  }
}

