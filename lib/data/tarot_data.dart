import '../models/tarot_card.dart';
import '../models/tarot_spread.dart';

const List<TarotCard> tarotCards = [
  TarotCard(
    id: 0,
    name: '愚者',
    englishName: 'The Fool',
    description: '象徵新的開始、冒險、無限可能、自發性與未知的旅程。',
  ),
  TarotCard(
    id: 1,
    name: '魔術師',
    englishName: 'The Magician',
    description: '象徵創造力、意志力、專注專一、資源整合與付諸行動。',
  ),
  TarotCard(
    id: 2,
    name: '女祭司',
    englishName: 'The High Priestess',
    description: '象徵直覺、潛意識、智慧、內省與靜止等待。',
  ),
  TarotCard(
    id: 3,
    name: '女皇',
    englishName: 'The Empress',
    description: '象徵豐盛、孕育、大自然、母性關懷與感官享受。',
  ),
  TarotCard(
    id: 4,
    name: '皇帝',
    englishName: 'The Emperor',
    description: '象徵權力、結構、穩定、理性控制與父親的形象。',
  ),
  TarotCard(
    id: 5,
    name: '教皇',
    englishName: 'The Hierophant',
    description: '象徵傳統、體制、精神導師、學習與道德規範。',
  ),
  TarotCard(
    id: 6,
    name: '戀人',
    englishName: 'The Lovers',
    description: '象徵選擇、和諧、愛情關係、內在價值觀的校準。',
  ),
  TarotCard(
    id: 7,
    name: '戰車',
    englishName: 'The Chariot',
    description: '象徵堅強意志、克服障礙、前進、自律與取得勝利。',
  ),
  TarotCard(
    id: 8,
    name: '力量',
    englishName: 'Strength',
    description: '象徵勇氣、內在力量、溫柔克剛、耐心與自我控制。',
  ),
  TarotCard(
    id: 9,
    name: '隱士',
    englishName: 'The Hermit',
    description: '象徵內省、尋求真理、孤獨、靜思與心靈導師。',
  ),
  TarotCard(
    id: 10,
    name: '命運之輪',
    englishName: 'Wheel of Fortune',
    description: '象徵命運契機、轉折點、好運、順應天意與循環。',
  ),
  TarotCard(
    id: 11,
    name: '正義',
    englishName: 'Justice',
    description: '象徵公平正義、真理、因果關係、冷靜決策與法律。',
  ),
  TarotCard(
    id: 12,
    name: '倒吊人',
    englishName: 'The Hanged Man',
    description: '象徵犧牲、換位思考、等待、限制與新的視角。',
  ),
  TarotCard(
    id: 13,
    name: '死神',
    englishName: 'Death',
    description: '象徵結束、轉變、新生、斷捨離與必經的變革。',
  ),
  TarotCard(
    id: 14,
    name: '節制',
    englishName: 'Temperance',
    description: '象徵平衡、調和、淨化、融合與適度中庸。',
  ),
  TarotCard(
    id: 15,
    name: '惡魔',
    englishName: 'The Devil',
    description: '象徵束縛、物慾誘惑、執著、陰暗面與成癮。',
  ),
  TarotCard(
    id: 16,
    name: '高塔',
    englishName: 'The Tower',
    description: '象徵突變、崩解、揭示真相、打破舊有格局的陣痛。',
  ),
  TarotCard(
    id: 17,
    name: '星星',
    englishName: 'The Star',
    description: '象徵希望、信心、療癒、平靜、靈感與宇宙祝福。',
  ),
  TarotCard(
    id: 18,
    name: '月亮',
    englishName: 'The Moon',
    description: '象徵不安、恐懼、潛意識、幻想、迷霧與未知。',
  ),
  TarotCard(
    id: 19,
    name: '太陽',
    englishName: 'The Sun',
    description: '象徵成功、喜悅、活力、光明前景、純真與溫暖。',
  ),
  TarotCard(
    id: 20,
    name: '審判',
    englishName: 'Judgement',
    description: '象徵覺醒、重生、重要決定、自我反省與解脫。',
  ),
  TarotCard(
    id: 21,
    name: '世界',
    englishName: 'The World',
    description: '象徵圓滿完成、旅程終點、完美整合與功德圓滿。',
  ),
];

const List<TarotSpread> tarotSpreads = [
  TarotSpread(name: '單張指引', cardCount: 1, positions: ['指引']),
  TarotSpread(name: '時間之流', cardCount: 3, positions: ['過去', '現在', '未來']),
];
