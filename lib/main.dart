import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/home_page.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMW Portfolio',
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        primaryColor: const Color(0xFF1C69D4),
        scaffoldBackgroundColor:
            Colors.transparent, // Makes scaffold transparent
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF1C69D4), // BMW Blue
          secondary: Color(0xFFE60012), // BMW Red
          surface: Colors.black,
        ),
      ),
      home: const GradientBackground(child: HomePage()),
    );
  }
}

// Wrapper for gradient background
class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF000000), // Deep Black
            Color(0xFF0A2342), // Midnight Navy (BMW vibe)
            Color(0xFF1C69D4), // BMW Blue
            Color(0xFFE60012), // BMW Red accent
          ],
          stops: [0.0, 0.4, 0.7, 1.0],
        ),
      ),
      child: child,
    );
  }
}
