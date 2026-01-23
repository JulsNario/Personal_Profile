import 'package:flutter/material.dart';
import '../widgets/menu_button.dart';
import 'profile_page.dart';

class StartMenu extends StatelessWidget {
  const StartMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
       decoration: const BoxDecoration(
          image: DecorationImage(
            // Use NetworkImage for internet links
            image: NetworkImage('https://th.bing.com/th/id/OIP.byYkV0R33jwuhm0J3xO8EQHaHa'), 
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title text with stylized NFS layout
            const Padding(
              padding: EdgeInsets.only(top: 80, left: 20),
              child: Text(
                "NFS\nUNBOUND",
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.black,
                  color: Colors.greenAccent,
                  fontStyle: FontStyle.italic,
                  height: 0.9,
                ),
              ),
            ),
            const Spacer(),
            // Menu items placed at the bottom left
            Padding(
              padding: const EdgeInsets.only(left: 30, bottom: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MenuButton(
                    text: "Start",
                    onPressed: () {
                      // Functional transition to the Profile Page
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProfilePage()),
                      );
                    },
                  ),
                  MenuButton(text: "New Game", onPressed: () {}),
                  MenuButton(text: "Load Game", onPressed: () {}),
                  MenuButton(text: "Settings", onPressed: () {}),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}