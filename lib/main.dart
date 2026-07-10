import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const AskTarotApp());
}

class AskTarotApp extends StatelessWidget {
  const AskTarotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '問問塔羅',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFFFD700), // Gold
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFFD700),
          secondary: Color(0xFF9C27B0), // Purple
          surface: Color(0xFF241442), // Mystical violet card surface
        ),
        scaffoldBackgroundColor: const Color(0xFF0F0C20),
        fontFamily: 'system-ui',
      ),
      home: const HomeScreen(),
    );
  }
}
