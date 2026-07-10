import 'package:flutter/material.dart';
import '../models/tarot_card.dart';

class TarotCardWidget extends StatelessWidget {
  final TarotCard? card;
  final bool isUpright;
  final bool showFront;
  final double width;
  final double height;
  final VoidCallback? onTap;

  const TarotCardWidget({
    super.key,
    this.card,
    this.isUpright = true,
    this.showFront = false,
    this.width = 120,
    this.height = 200,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget cardBody;

    if (showFront && card != null) {
      // Card Front View
      cardBody = Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
          image: const DecorationImage(
            image: AssetImage('assets/images/card_front_placeholder.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            color: Colors.black.withOpacity(0.2), // Subtle overlay for readability
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top Number or Symbol
                Text(
                  'NO. ${card!.id}',
                  style: TextStyle(
                    color: Colors.amber[200],
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    fontFamily: 'serif',
                  ),
                ),
                // Card Name (Traditional Chinese)
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      card!.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                        shadows: [
                          Shadow(
                            color: Colors.black,
                            offset: Offset(1, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      card!.englishName,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey[300],
                        fontSize: 10,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
                // Bottom indicator
                Text(
                  isUpright ? '★ 正位 ★' : '☆ 逆位 ☆',
                  style: TextStyle(
                    color: isUpright ? Colors.amber[300] : Colors.deepOrangeAccent[100],
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      // Handle Reversed position rotation
      if (!isUpright) {
        cardBody = RotatedBox(
          quarterTurns: 2, // 180 degrees
          child: cardBody,
        );
      }
    } else {
      // Card Back View
      cardBody = Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
          image: const DecorationImage(
            image: AssetImage('assets/images/card_back.png'),
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: cardBody,
      ),
    );
  }
}
