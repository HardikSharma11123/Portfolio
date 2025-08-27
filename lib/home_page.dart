import 'package:flutter/material.dart';
import 'package:portfolio/sections/about_section.dart';
import 'package:portfolio/sections/contact_section.dart';
import 'package:portfolio/sections/hero_section.dart';
import 'package:portfolio/sections/projects_sections.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const HeroSection(),
            const SizedBox(height: 60),
            const AboutSection(),

            const SizedBox(height: 60),
            ProjectsSections(),
            const SizedBox(height: 60),
            const ContactSection(),
          ],
        ),
      ),
    );
  }
}
