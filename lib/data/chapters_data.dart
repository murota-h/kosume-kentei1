import '../models/chapter_info.dart';
import 'content/ch1_skin_basic.dart';
import 'content/ch2_skin_applied.dart';
import 'content/ch3_hair.dart';
import 'content/ch4_nail.dart';
import 'content/ch5_ingredients.dart';
import 'content/ch6_uv_aging.dart';
import 'content/ch7_law.dart';
import 'content/ch8_skincare_practice.dart';

final List<ChapterInfo> chaptersData = [
  ChapterInfo(
    number: 1,
    title: '皮膚科学 基礎',
    emoji: '🔬',
    description: '皮膚の構造・細胞・バリア機能の基本',
    contentBuilder: ch1Content,
  ),
  ChapterInfo(
    number: 2,
    title: '皮膚科学 応用',
    emoji: '🧬',
    description: 'メラニン生成・肌トラブル・スキンタイプ',
    contentBuilder: ch2Content,
  ),
  ChapterInfo(
    number: 3,
    title: '毛髪科学',
    emoji: '💈',
    description: '毛髪の構造・成分・ヘアサイクル',
    contentBuilder: ch3Content,
  ),
  ChapterInfo(
    number: 4,
    title: '爪科学',
    emoji: '💅',
    description: '爪の構造・成分・ネイルケア',
    contentBuilder: ch4Content,
  ),
  ChapterInfo(
    number: 5,
    title: '化粧品成分学',
    emoji: '⚗️',
    description: '保湿・美白・界面活性剤などの成分',
    contentBuilder: ch5Content,
  ),
  ChapterInfo(
    number: 6,
    title: '美容皮膚科学',
    emoji: '☀️',
    description: 'UV・老化・抗酸化・美白メカニズム',
    contentBuilder: ch6Content,
  ),
  ChapterInfo(
    number: 7,
    title: '化粧品の法律・規制',
    emoji: '📋',
    description: '薬機法・成分表示・広告規制',
    contentBuilder: ch7Content,
  ),
  ChapterInfo(
    number: 8,
    title: 'スキンケア実践',
    emoji: '✨',
    description: '正しいスキンケア・メイクアップの方法',
    contentBuilder: ch8Content,
  ),
];
