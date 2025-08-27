import 'package:flutter/material.dart';

class HoverContainer extends StatefulWidget {
  const HoverContainer({super.key});

  @override
  State<HoverContainer> createState() => _HoverContainerState();
}

class _HoverContainerState extends State<HoverContainer> {
  bool _isHower = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHower = true),
      onExit: (_) => setState(() => _isHower = false),
      child: AnimatedScale(
        scale: _isHower ? 1.1 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            image: const DecorationImage(
              image: AssetImage("images/devops.png"),
              fit: BoxFit.cover, // keeps aspect ratio inside container
            ),
            color: Colors.amber.withOpacity(0.8),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
