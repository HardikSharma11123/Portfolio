import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/widgets/hover_container.dart';
import 'package:url_launcher/url_launcher.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),

      // Remove color property or set to Colors.transparent
      // color: Colors.transparent, // This line can be removed entirely
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _showlinks(
                icon: Icons.code,
                label: "Github",
                onTap: () {
                  launchUrl(Uri.parse('https://github.com'));
                },
                color: Colors.tealAccent,
              ),
              SizedBox(width: 20),
              _showlinks(
                icon: Icons.code,
                label: "LinkedIn", // Fixed typo
                onTap: () {
                  launchUrl(Uri.parse('https://linkedin.com')); // Fixed URL
                },
                color: Colors.tealAccent,
              ),
            ],
          ),
          const SizedBox(height: 30),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "WHAT'S ",
                  style: GoogleFonts.comfortaa(
                    fontSize: 72,
                    color: Color.fromARGB(255, 203, 228, 216),
                    letterSpacing: 2,
                  ),
                ),
                TextSpan(
                  text: "HARDIK",
                  style: GoogleFonts.borel(
                    fontSize: 82,
                    color: Color.fromARGB(255, 203, 228, 216),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "DOING THESE DAYS?",
            style: GoogleFonts.comfortaa(
              fontSize: 72,
              color: Color.fromARGB(255, 203, 228, 216),
              letterSpacing: 2,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              HoverContainer(),
              HoverContainer(),
              HoverContainer(),
              HoverContainer(),
              HoverContainer(),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _showlinks({
  required IconData icon,
  required String label,
  required VoidCallback onTap,
  required Color color,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(6),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: color.withOpacity(0.5)),
        borderRadius: BorderRadius.circular(6),
        // Optional: Add semi-transparent background
        // color: Colors.black.withOpacity(0.1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 24, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 18,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}
