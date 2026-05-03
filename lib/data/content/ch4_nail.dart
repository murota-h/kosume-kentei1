import 'package:flutter/material.dart';
import '../../models/content_block.dart';

List<ContentBlock> ch4Content() => [
  SectionTitleBlock('💅', '爪の各部位と名称'),
  LayerDiagramBlock('爪の各部位（爪先→根元）', [
    LayerItem(const Color(0xFFFFE4E1), '先端', '爪甲（そうこう）', 'ケラチンの積み重なり'),
    LayerItem(const Color(0xFFFFB3D1), '側面', '側爪郭', '爪の両サイドの皮膚'),
    LayerItem(const Color(0xFFFFF0D6), '根元皮膚', '爪上皮（キューティクル）', '細菌侵入防止バリア'),
    LayerItem(const Color(0xFFE8F8EE), '根元', '爪半月（ルヌーラ）', '白い半月形の部分'),
    LayerItem(const Color(0xFFF3EEFF), '最深部', '爪母（そうぼ）', '爪を産生する細胞層'),
    LayerItem(const Color(0xFFFFD6EC), '裏面', '爪床（そうしょう）', 'ピンク色・栄養供給'),
  ]),

  SectionTitleBlock('🧪', '爪の化学組成'),
  BarChartBlock('爪の成分比率', [
    ChartBarItem('ケラチン', 80, const Color(0xFFFF6B9D)),
    ChartBarItem('水分', 12, const Color(0xFF87CEEB)),
    ChartBarItem('脂質', 5, const Color(0xFFFFD700)),
    ChartBarItem('その他', 3, const Color(0xFFC4A0F5)),
  ], '%'),

  SectionTitleBlock('📏', '爪の成長速度'),
  TableBlock(
    ['部位', '1日', '1ヶ月'],
    [
      ['手爪', '約0.1mm', '約3mm'],
      ['足爪', '約0.05mm', '約1.5mm'],
    ],
  ),
  PointBox('成長に影響する要因', '夏は速く・冬は遅い。若い人が速く・高齢者は遅い。利き手の方が速く成長する傾向。', PointBoxColor.gold),

  SectionTitleBlock('⚠️', '主な爪のトラブル'),
  TableBlock(
    ['症状', '原因', '対処'],
    [
      ['二枚爪（層状分裂）', '乾燥・アセトン過剰使用・水仕事', '保湿・アセトン控える'],
      ['巻き爪', '深爪・不適切なカット・外圧', 'スクエアオフカット'],
      ['爪白癬（水虫）', '白癬菌（真菌）感染', '抗真菌薬治療'],
      ['爪甲剥離症', '感染・薬剤・外傷', '原因除去・皮膚科受診'],
      ['スプーン爪（匙状爪）', '鉄欠乏性貧血', '栄養改善・受診'],
    ],
  ),

  SectionTitleBlock('✂️', '正しい爪のケア'),
  PointBox('カット方法', 'スクエアオフ（四角く切り角を少し丸める）が巻き爪予防に最適。丸く切りすぎると爪が皮膚に食い込みやすい。', PointBoxColor.rose),
  PointBox('保湿', '爪周りのキューティクルとネイルプレートを定期的にオイルやハンドクリームで保湿することで乾燥・二枚爪を防ぐ。', PointBoxColor.mint),
  PointBox('ネイルケア頻度', '除光液（アセトン入り）の使いすぎは爪の乾燥・脆弱化の原因。アセトンフリー製品の選択も有効。', PointBoxColor.lavender),

  SectionTitleBlock('💊', '爪に関する主要栄養素'),
  TableBlock(
    ['栄養素', '役割'],
    [
      ['ビオチン（ビタミンH）', 'ケラチン産生補酵素。爪の強度・成長に最重要'],
      ['タンパク質', '爪の主成分（ケラチン）の原料'],
      ['鉄', '不足で爪が脆くなる・スプーン爪'],
      ['亜鉛', 'タンパク質合成・細胞分裂に必要'],
      ['ビタミンC', 'コラーゲン合成促進・爪床の健康'],
    ],
  ),
];
