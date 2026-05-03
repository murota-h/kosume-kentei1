import 'package:flutter/material.dart';
import '../../models/content_block.dart';

List<ContentBlock> ch3Content() => [
  SectionTitleBlock('💈', '毛髪の断面構造'),
  TextBlock('毛髪は外側から「キューティクル（毛小皮）」「コルテックス（毛皮質）」「メデュラ（毛髄質）」の3層構造です。'),
  LayerDiagramBlock('毛髪断面（外→内）', [
    LayerItem(const Color(0xFFFFE4B5), '外層', 'キューティクル', 'ウロコ状・保護・ツヤ'),
    LayerItem(const Color(0xFFFFB3D1), '中間', 'コルテックス', '強度・色・弾力の80〜90%'),
    LayerItem(const Color(0xFFF3EEFF), '中心', 'メデュラ', '空洞状・産毛にはない場合も'),
  ]),

  SectionTitleBlock('🔗', '毛髪の主要結合'),
  TableBlock(
    ['結合名', '特徴', '関連施術'],
    [
      ['SS結合（シスチン結合）', '最も強い共有結合。ケラチンの強度を決定', 'パーマ・縮毛矯正'],
      ['水素結合', '水で切れ乾燥で戻る弱い結合', 'ブロー・アイロン'],
      ['塩結合（イオン結合）', '酸・アルカリで切れる', 'カラー・パーマ'],
    ],
  ),
  PointBox('パーマの原理', '①還元剤でSS結合を切断→②ロッドで形状を変える→③酸化剤でSS結合を再形成。この順序でウェーブを作る。', PointBoxColor.rose),

  SectionTitleBlock('🔄', 'ヘアサイクル（毛周期）'),
  BarChartBlock('毛周期の各期間', [
    ChartBarItem('成長期', 85, const Color(0xFF7ECFA0)),
    ChartBarItem('退行期', 2, const Color(0xFFFFD700)),
    ChartBarItem('休止期', 13, const Color(0xFFC4A0F5)),
  ], '%'),
  TableBlock(
    ['期', '期間', '特徴'],
    [
      ['成長期', '2〜6年', '毛母細胞が活発に分裂。頭髪の約85%'],
      ['退行期', '2〜3週間', '細胞分裂停止。毛根が縮小'],
      ['休止期', '3〜4ヶ月', '毛が自然に脱落する準備'],
    ],
  ),

  SectionTitleBlock('⚗️', '毛髪の化学組成'),
  TableBlock(
    ['成分', '割合'],
    [
      ['タンパク質（ケラチン）', '約80〜90%'],
      ['水分', '約10〜15%'],
      ['脂質', '約1〜6%'],
      ['メラニン色素', '約1〜3%'],
      ['微量元素', '微量'],
    ],
  ),
  PointBox('ケラチンの特徴', 'ケラチンはシスチン（SS結合）を多く含む繊維状タンパク質。爪・皮膚の角層も同じハードケラチン。', PointBoxColor.gold),

  SectionTitleBlock('🚿', 'シャンプーとコンディショナー'),
  TableBlock(
    ['製品', '主な界面活性剤', '役割'],
    [
      ['シャンプー', 'アニオン性（ラウレス硫酸Na等）', '皮脂・汚れを乳化洗浄'],
      ['コンディショナー', 'カチオン性（塩化ステアリルTMA等）', 'キューティクル整え・指通り改善'],
      ['トリートメント', 'カチオン性＋油性成分', '毛髪内部への補修・保湿'],
    ],
  ),

  SectionTitleBlock('🎨', '染毛剤の種類'),
  TableBlock(
    ['種類', '仕組み', '持続'],
    [
      ['酸化染毛剤', '酸化染料＋H₂O₂でメラニン脱色＋発色', '永続的'],
      ['ヘアマニキュア', '酸性染料が表面に吸着', '徐々に落ちる'],
      ['カラーリンス', '直接染料が一時的に吸着', '数回で落ちる'],
      ['ヘナ（植物性）', 'ローソン（天然色素）が結合', '徐々に落ちる'],
    ],
  ),

  SectionTitleBlock('💊', '毛髪の健康を保つ栄養素'),
  PointBox('ビオチン', 'ケラチン産生に不可欠なビタミンB群。不足すると毛髪が脆弱化・脱毛が増える。', PointBoxColor.mint),
  PointBox('亜鉛', 'タンパク質合成・細胞分裂に関与。不足は脱毛の原因の一つ。', PointBoxColor.lavender),
  PointBox('鉄', '酸素運搬に必要。鉄欠乏性貧血では毛母細胞への栄養供給が低下し脱毛が増える。', PointBoxColor.rose),
];
