import 'package:flutter/material.dart';
import '../models/tarot_spread.dart';
import 'draw_card_screen.dart';

class ShuffleScreen extends StatefulWidget {
  final TarotSpread spread;
  final String question;

  const ShuffleScreen({
    super.key,
    required this.spread,
    required this.question,
  });

  @override
  State<ShuffleScreen> createState() => _ShuffleScreenState();
}

class _ShuffleScreenState extends State<ShuffleScreen>
    with SingleTickerProviderStateMixin {
  double _shuffleProgress = 0.0; // Shuffling progress from 0.0 to 1.0
  bool _shuffleCompleted = false;

  // Interactively tracked drag offsets
  double _dragX = 0.0;
  double _dragY = 0.0;

  // Smoothly snap the cards back when the user releases their finger
  late AnimationController _snapController;
  late Animation<Offset> _snapOffsetAnimation;
  Offset _dragOffsetAtRelease = Offset.zero;

  @override
  void initState() {
    super.initState();
    _snapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _snapOffsetAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _snapController,
      curve: Curves.easeOutBack, // Playful bouncy return
    ));

    _snapController.addListener(() {
      setState(() {
        _dragX = _snapOffsetAnimation.value.dx;
        _dragY = _snapOffsetAnimation.value.dy;
      });
    });
  }

  @override
  void dispose() {
    _snapController.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_shuffleCompleted) return;

    if (_snapController.isAnimating) {
      _snapController.stop();
    }

    setState(() {
      _dragX += details.delta.dx;
      _dragY += details.delta.dy;

      // Bound the drag offsets so cards don't fly off-screen
      _dragX = _dragX.clamp(-150.0, 150.0);
      _dragY = _dragY.clamp(-150.0, 150.0);

      // Increase progress by total drag distance
      final distance = details.delta.distance;
      _shuffleProgress = (_shuffleProgress + distance / 600.0).clamp(0.0, 1.0);

      if (_shuffleProgress >= 1.0) {
        _shuffleCompleted = true;
        _dragX = 0.0;
        _dragY = 0.0;
      }
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (_shuffleCompleted) return;

    _dragOffsetAtRelease = Offset(_dragX, _dragY);
    _snapOffsetAnimation = Tween<Offset>(
      begin: _dragOffsetAtRelease,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _snapController,
      curve: Curves.easeOutBack,
    ));

    _snapController.reset();
    _snapController.forward();
  }

  void _onDraw() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DrawCardScreen(
          spread: widget.spread,
          question: widget.question,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          '手動洗牌與淨心',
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
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                Text(
                  '閉上雙眼，默念你的問題：',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.purple[100],
                    fontSize: 15,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '「${widget.question}」',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const Spacer(),

                // Drag Gesture Detector covering card stack area
                GestureDetector(
                  onPanUpdate: _onPanUpdate,
                  onPanEnd: _onPanEnd,
                  child: Container(
                    color: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: SizedBox(
                        width: 180,
                        height: 290,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Card 3 (Bottom layer)
                            Transform.translate(
                              offset: Offset(
                                -8 + (_dragX * 0.4),
                                8 - (_dragY * 0.4),
                              ),
                              child: Transform.rotate(
                                angle: 0.04 + (_dragX * 0.0008),
                                child: _buildCardBackPlaceholder(),
                              ),
                            ),
                            // Card 2 (Middle layer)
                            Transform.translate(
                              offset: Offset(
                                8 - (_dragX * 0.8),
                                -8 - (_dragY * 0.8),
                              ),
                              child: Transform.rotate(
                                angle: -0.04 - (_dragX * 0.0015),
                                child: _buildCardBackPlaceholder(),
                              ),
                            ),
                            // Card 1 (Top/Active Drag Card)
                            Transform.translate(
                              offset: Offset(_dragX, _dragY),
                              child: Transform.rotate(
                                angle: _dragX * 0.002,
                                child: _buildCardBackPlaceholder(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const Spacer(),

                // Shuffling Interactive Instructions & Progress bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: _shuffleProgress,
                          backgroundColor: Colors.white10,
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFD700)),
                          minHeight: 8,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _shuffleCompleted
                            ? '✨ 洗牌完成！請點選下方按鈕開始抽牌 ✨'
                            : '手動洗牌中：${(_shuffleProgress * 100).toInt()}%',
                        style: TextStyle(
                          color: _shuffleCompleted ? const Color(0xFFFFD700) : Colors.purple[100],
                          fontSize: 14,
                          fontWeight: _shuffleCompleted ? FontWeight.bold : FontWeight.normal,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Shuffling Guide instructions
                if (!_shuffleCompleted)
                  Text(
                    '👉 請在上方卡牌區域任意「拖曳」或「滑動」來親自洗牌',
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 13,
                    ),
                  )
                else
                  Container(
                    width: double.infinity,
                    height: 56,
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
                      onPressed: _onDraw,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                      child: const Text(
                        '開始抽牌',
                        style: TextStyle(
                          color: Color(0xFF241442),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 4,
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCardBackPlaceholder() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        image: const DecorationImage(
          image: AssetImage('assets/images/card_back.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
