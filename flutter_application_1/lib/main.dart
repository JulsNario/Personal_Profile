import 'package:flutter/material.dart';
import 'screens/start_menu.dart';

void main() {
  runApp(const NFSPortfolio());
}

class NFSPortfolio extends StatelessWidget {
  const NFSPortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NFS Portfolio',
      debugShowCheckedModeBanner: false,
      // Global theme set to Dark for the NFS aesthetic
      theme: ThemeData(brightness: Brightness.dark),
      // The app starts on the StartMenu screen
      home: const StartMenu(),
    );
  }
}