import 'dart:math';
import 'package:flutter/material.dart';
import '../data/tarot_data.dart';
import '../models/tarot_card.dart';
import '../models/tarot_result.dart';
import '../models/tarot_spread.dart';
import '../widgets/tarot_card_widget.dart';
import 'result_screen.dart';

class DrawCardScreen extends StatefulWidget {
  final TarotSpread spread;
  final String question;

  const DrawCardScreen({
    super.key,
    required this.spread,
    required this.question,
  });

  @override
  State<DrawCardScreen> createState() => _DrawCardScreenState();
}

class _DrawCardScreenState extends State<DrawCardScreen> {
  // Complete shuffled deck of 22 Major Arcana
  late List<TarotCard> _deck;
  
  // Results drawn so far
  final List<TarotResult> _drawnResults = [];
  
  // Track which indices of the on-screen deck have been clicked
  final Set<int> _clickedIndices = {};
  
  // Random generator
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    // Copy the 22 cards and shuffle them
    _deck = List<TarotCard>.from(tarotCards)..shuffle(_random);
  }

  void _drawCard(int index) {
    if (_drawnResults.length >= widget.spread.cardCount) return;
    if (_clickedIndices.contains(index)) return;

    setState(() {
      _clickedIndices.add(index);
      
      // Get the next card from our shuffled deck (guarantees no duplicates)
      final card = _deck[_drawnResults.length];
      
      // Randomly determine upright or reversed (true = upright, false = reversed)
      final isUpright = _random.nextBool();
      
      // Map to the corresponding position name in the spread
      final positionName = widget.spread.positions[_drawnResults.length];

      _drawnResults.add(
        TarotResult(
          card: card,
          isUpright: isUpright,
          positionName: positionName,
        ),
      );
    });
  }

  void _goToResult() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          spread: widget.spread,
          question: widget.question,
          results: _drawnResults,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDone = _drawnResults.length == widget.spread.cardCount;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          '抽取塔羅牌',
          style: TextStyle(
            color: Color(0xFFFFD700),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFFFFD700)),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0F0C20),
              Color(0xFF241442),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 8),
                // Heading state
                Text(
                  isDone
                      ? '已抽牌完成，請查看占卜結果'
                      : '請依序點選下方卡牌，抽出「${widget.spread.positions[_drawnResults.length]}」牌',
                  style: TextStyle(
                    color: Colors.purple[100],
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '進度：${_drawnResults.length} / ${widget.spread.cardCount}',
                  style: const TextStyle(
                    color: Color(0xFFFFD700),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // Card deck to select from
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.6,
                    ),
                    itemCount: 12, // Display 12 card backs for the user to choose from
                    itemBuilder: (context, index) {
                      final hasBeenClicked = _clickedIndices.contains(index);
                      return Opacity(
                        opacity: hasBeenClicked ? 0.3 : 1.0,
                        child: TarotCardWidget(
                          showFront: false,
                          width: 80,
                          height: 130,
                          onTap: isDone || hasBeenClicked ? null : () => _drawCard(index),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 16),
                Divider(color: Colors.white.withOpacity(0.15)),
                const SizedBox(height: 8),

                // Drawn Cards Slots Area
                Text(
                  '已抽取的牌位：',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 190,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(widget.spread.cardCount, (index) {
                      final hasResult = index < _drawnResults.length;
                      final positionName = widget.spread.positions[index];

                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            positionName,
                            style: TextStyle(
                              color: hasResult ? Colors.white : Colors.white38,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (hasResult)
                            TarotCardWidget(
                              card: _drawnResults[index].card,
                              isUpright: _drawnResults[index].isUpright,
                              showFront: true,
                              width: 90,
                              height: 145,
                            )
                          else
                            Container(
                              width: 90,
                              height: 145,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.white24,
                                  style: BorderStyle.values[1], // dashed
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white.withOpacity(0.02),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.add,
                                  color: Colors.white12,
                                  size: 28,
                                ),
                              ),
                            ),
                        ],
                      );
                    }),
                  ),
                ),

                const SizedBox(height: 16),

                // Action Button (Show Results)
                if (isDone)
                  Container(
                    width: double.infinity,
                    height: 56,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFFFD700),
                          Color(0xFFFFA500),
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
                      onPressed: _goToResult,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                      child: const Text(
                        '查看結果',
                        style: TextStyle(
                          color: Color(0xFF241442),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 4,
                        ),
                      ),
                    ),
                  )
                else
                  const SizedBox(height: 72), // Maintain spacing matching the button height
              ],
            ),
          ),
        ),
      ),
    );
  }
}
