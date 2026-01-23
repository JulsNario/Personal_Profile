import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MenuButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const MenuButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: GoogleFonts.permanentMarker(
          fontSize: 32,
          color: const Color(0xFF39FF14),
          shadows: [const Shadow(blurRadius: 10, color: Colors.black)],
        ),
      ),
    );
  }
}