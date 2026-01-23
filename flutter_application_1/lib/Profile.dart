import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/glass_card.dart';
import '../widgets/achievement_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView( // Enables scrolling for mobile responsiveness
        child: Column(
          children: [
            // Top section containing the bio and car image
            Container(
              height: 450,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImagehttps://asiapacificcollege-my.sharepoint.com/personal/jlnario_student_apc_edu_ph/Documents/Microsoft%20Teams%20Chat%20Files/Media-removebg-preview.png,
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  const Positioned(
                    top: 60,
                    left: 20,
                    child: GlassCard(
                      title: "About me",
                      content: "Julius Cesar L. Nario • 19yrs\nIT Student\nTarget: 6-digit tech career",
                    ),
                  ),
                ],
              ),
            ),
            
            // Achievements Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("ACHIEVEMENTS", style: GoogleFonts.rockSalt(fontSize: 20)),
                  const SizedBox(height: 10),
                  const Row(
                    children: [
                      AchievementCard(text: "PNPA Passer"),
                      SizedBox(width: 10),
                      AchievementCard(text: "Honors Student"),
                    ],
                  ),
                ],
              ),
            ),

            // Project Map Section
            const Text("PROJECT MAP", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Container(
              height: 300,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: const DecorationImage(
                  image: AssetImage('assets/map.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}