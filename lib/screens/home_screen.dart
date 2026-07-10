import 'package:flutter/material.dart';
import 'spread_selection_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0F0C20), // Deep space black-purple
              Color(0xFF241442), // Deep mystical violet
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                // App Title with premium style
                const Text(
                  '問問塔羅',
                  style: TextStyle(
                    color: Color(0xFFFFD700), // Gold color
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 8,
                    shadows: [
                      Shadow(
                        color: Colors.black54,
                        offset: Offset(2, 2),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'TAROT AI PROMPT GENERATOR',
                  style: TextStyle(
                    color: Colors.purple[100],
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 4,
                  ),
                ),
                const Spacer(),
                // Main Illustration Card
                Container(
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 15,
                        spreadRadius: 2,
                        offset: const Offset(0, 8),
                      ),
                      BoxShadow(
                        color: Colors.purple.withOpacity(0.2),
                        blurRadius: 25,
                        spreadRadius: -2,
                        offset: const Offset(0, 0),
                      ),
                    ],
                    image: const DecorationImage(
                      image: AssetImage('assets/images/home_hero.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const Spacer(),
                // Introduction Text
                Text(
                  '藉由 22 張大阿爾克那塔羅牌的指引，為你的問題生成專屬的 AI 解讀 Prompt。\n\n請先靜下心來，準備好你的問題，讓我們開始占卜旅程。',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey[300],
                    fontSize: 15,
                    height: 1.6,
                    letterSpacing: 1.2,
                  ),
                ),
                const Spacer(),
                // Start Button with Golden Gradient style
                Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFFD700), // Gold
                        Color(0xFFFFA500), // Orange-gold
                      ],
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFD700).withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SpreadSelectionScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    child: const Text(
                      '開始占卜',
                      style: TextStyle(
                        color: Color(0xFF241442), // Deep purple text for contrast
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
