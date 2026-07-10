import 'tarot_card.dart';

class TarotResult {
  final TarotCard card;
  final bool isUpright;
  final String positionName;

  const TarotResult({
    required this.card,
    required this.isUpright,
    required this.positionName,
  });
}
