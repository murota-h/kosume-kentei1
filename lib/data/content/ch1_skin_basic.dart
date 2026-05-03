import 'package:flutter/material.dart';
import '../../models/content_block.dart';

List<ContentBlock> ch1Content() => [
  SectionTitleBlock('🔬', '皮膚の基本構造'),
  TextBlock('皮膚は体の最大の器官で、表面積は約1.6㎡、重量は体重の約16%を占めます。外側から「表皮」「真皮」「皮下組織」の3層で構成されています。'),
  LayerDiagramBlock('皮膚の3層構造', [
    LayerItem(const Color(0xFFFFE4E1), '①', '表皮', '約0.1〜0.3mm'),
    LayerItem(const Color(0xFFFFB3D1), '②', '真皮', '約1〜3mm'),
    LayerItem(const Color(0xFFFFF0D6), '③', '皮下組織', '数mm〜数cm'),
  ]),

  SectionTitleBlock('🧱', '表皮の4層構造'),
  TextBlock('表皮はさらに4層に分かれ、基底層→有棘層→顆粒層→角層と上方向へ移行します。'),
  LayerDiagramBlock('表皮の4層（外側→内側）', [
    LayerItem(const Color(0xFFF5F5DC), '一番外', '角層（かくそう）', 'バリア・保湿の主役'),
    LayerItem(const Color(0xFFFFE4B5), '↑', '顆粒層（かりゅうそう）', 'タイトジャンクション'),
    LayerItem(const Color(0xFFFFD700), '↑', '有棘層（ゆうきょくそう）', '免疫細胞が存在'),
    LayerItem(const Color(0xFFFF8C69), '最下部', '基底層（きていそう）', '幹細胞・メラノサイト'),
  ]),

  SectionTitleBlock('👥', '表皮の4種類の細胞'),
  TableBlock(
    ['細胞名', '場所', '主な役割'],
    [
      ['ケラチノサイト', '全層（約90%）', 'ターンオーバーの主役・角化'],
      ['メラノサイト', '基底層', 'メラニン産生・UV防御'],
      ['ランゲルハンス細胞', '有棘層', '免疫応答（抗原提示）'],
      ['メルケル細胞', '基底層', '触覚受容（軽い接触）'],
    ],
  ),

  SectionTitleBlock('💧', 'NMF（天然保湿因子）'),
  PointBox('定義', 'Natural Moisturizing Factor。角層細胞内の水溶性保湿成分の総称。フィラグリンが分解されて生成される。', PointBoxColor.rose),
  TableBlock(
    ['成分', '割合'],
    [
      ['アミノ酸類', '約40%'],
      ['ピロリドンカルボン酸（PCA）', '約12%'],
      ['乳酸', '約7%'],
      ['尿素', '約7%'],
      ['その他', '約34%'],
    ],
  ),

  SectionTitleBlock('🛡️', 'バリア機能の3要素'),
  PointBox('セラミド', '角層細胞間脂質の主成分（約40〜50%）。ラメラ構造を形成して水分を保持し、外来物質の侵入を防ぐ。', PointBoxColor.gold),
  PointBox('NMF', '角層細胞内の水溶性保湿成分。アミノ酸・PCA・乳酸などから構成。水分を吸着保持する。', PointBoxColor.lavender),
  PointBox('タイトジャンクション', '顆粒層の細胞間密着結合。物質の通過を選択的に制御する。', PointBoxColor.mint),

  SectionTitleBlock('🔄', 'ターンオーバー'),
  PointBox('周期', '基底層で生まれたケラチノサイトが角層まで移行し垢として剥落するまで約28日（加齢で延長）。', PointBoxColor.rose),
  FlowChartBlock('ターンオーバーの流れ', [
    FlowItem('基底層で分裂', '幹細胞が分裂', const Color(0xFFFF6B9D)),
    FlowItem('有棘層', 'デスモソームで結合', const Color(0xFFFFB07C)),
    FlowItem('顆粒層', 'ケラトヒアリン顆粒形成', const Color(0xFFFFD700)),
    FlowItem('角層', 'NMF・セラミドが充填', const Color(0xFF7ECFA0)),
    FlowItem('垢として剥落', '約28日で完了', const Color(0xFFC4A0F5)),
  ]),

  SectionTitleBlock('🏗️', '真皮の構造と成分'),
  TextBlock('真皮は表皮の下にある厚い層で、皮膚の張り・弾力・強度を担います。'),
  TableBlock(
    ['成分', '特徴'],
    [
      ['コラーゲン', '真皮タンパク質の約70%。皮膚の張りと強度'],
      ['エラスチン', '弾性繊維。皮膚の弾力・跳ね返り'],
      ['ヒアルロン酸', '1gで約6Lの水を保持する多糖類'],
      ['繊維芽細胞', 'コラーゲン等を産生する主要細胞'],
    ],
  ),
  PointBox('加齢による変化', 'コラーゲン・エラスチン・ヒアルロン酸はすべて加齢で減少→しわ・たるみの原因になる。', PointBoxColor.gold),
];
