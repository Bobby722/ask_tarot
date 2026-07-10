import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/tarot_spread.dart';
import '../models/tarot_result.dart';
import '../widgets/tarot_card_widget.dart';

class ResultScreen extends StatelessWidget {
  final TarotSpread spread;
  final String question;
  final List<TarotResult> results;

  const ResultScreen({
    super.key,
    required this.spread,
    required this.question,
    required this.results,
  });

  String _generatePrompt() {
    final buffer = StringBuffer();
    buffer.writeln('請幫我解讀以下塔羅牌結果。');
    buffer.writeln();
    buffer.writeln('我的問題：');
    buffer.writeln(question);
    buffer.writeln();
    buffer.writeln('使用牌陣：');
    buffer.writeln(spread.name);
    buffer.writeln();
    buffer.writeln('抽牌結果：');
    for (final result in results) {
      final direction = result.isUpright ? '正位' : '逆位';
      buffer.writeln('${result.positionName}：${result.card.name} $direction');
    }
    buffer.writeln();
    buffer.writeln('請根據我的問題與牌陣位置進行整體解讀，不要只分別介紹每張牌的牌義。');
    buffer.writeln();
    buffer.writeln('最後請整理：');
    buffer.writeln();
    buffer.writeln('1. 整體狀況');
    buffer.writeln('2. 可能的機會或阻礙');
    buffer.writeln('3. 一項具體建議');
    buffer.writeln();
    buffer.write('請避免使用過度絕對或恐嚇性的語氣。');
    
    return buffer.toString();
  }

  void _copyToClipboard(BuildContext context) {
    final prompt = _generatePrompt();
    Clipboard.setData(ClipboardData(text: prompt)).then((_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.check_circle, color: Colors.amber),
                SizedBox(width: 12),
                Text(
                  'Prompt 已複製！',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            backgroundColor: const Color(0xFF381E72),
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    });
  }

  void _restart(BuildContext context) {
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          '占卜結果',
          style: TextStyle(
            color: Color(0xFFFFD700),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false, // Don't show back button to prevent going back to draw state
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Question Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.help_outline, color: Colors.amber[200], size: 20),
                          const SizedBox(width: 8),
                          Text(
                            '你的問題',
                            style: TextStyle(
                              color: Colors.purple[100],
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        question,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.widgets_outlined, color: Colors.purple[200], size: 16),
                          const SizedBox(width: 6),
                          Text(
                            '牌陣：${spread.name}',
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                const Text(
                  '抽卡結果',
                  style: TextStyle(
                    color: Color(0xFFFFD700),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 16),

                // Cards list display
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final result = results[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.03),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.06),
                        ),
                      ),
                      child: Row(
                        children: [
                          // Card widget representation
                          TarotCardWidget(
                            card: result.card,
                            isUpright: result.isUpright,
                            showFront: true,
                            width: 85,
                            height: 140,
                          ),
                          const SizedBox(width: 20),
                          // Card Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.purple.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '牌位：${result.positionName}',
                                    style: TextStyle(
                                      color: Colors.purple[100],
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Text(
                                      result.card.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      result.isUpright ? '(正位)' : '(逆位)',
                                      style: TextStyle(
                                        color: result.isUpright ? Colors.amber[300] : Colors.deepOrangeAccent[100],
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  result.card.description,
                                  style: TextStyle(
                                    color: Colors.grey[350],
                                    fontSize: 13,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),
                
                // Copy Prompt Button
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
                  child: ElevatedButton.icon(
                    onPressed: () => _copyToClipboard(context),
                    icon: const Icon(Icons.copy, color: Color(0xFF241442)),
                    label: const Text(
                      '複製 Prompt',
                      style: TextStyle(
                        color: Color(0xFF241442),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Restart Button
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: OutlinedButton.icon(
                    onPressed: () => _restart(context),
                    icon: const Icon(Icons.refresh, color: Color(0xFFFFD700)),
                    label: const Text(
                      '重新占卜',
                      style: TextStyle(
                        color: Color(0xFFFFD700),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFFFD700), width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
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
