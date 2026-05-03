import 'package:flutter/material.dart';
import '../../models/content_block.dart';

List<ContentBlock> ch6Content() => [
  SectionTitleBlock('☀️', '紫外線の種類と特徴'),
  TableBlock(
    ['種類', '波長', '地表到達', '主な影響'],
    [
      ['UV-A', '320〜400nm', '到達する（窓ガラスも通過）', '光老化・真皮ダメージ'],
      ['UV-B', '280〜320nm', '一部到達（雲・ガラスで減衰）', '日焼け（サンバーン）・炎症'],
      ['UV-C', '200〜280nm', '大気（オゾン層）で吸収', '地表ではほぼゼロ'],
    ],
  ),
  PointBox('光老化の主因はUV-A', 'UV-Aは波長が長く真皮まで到達しコラーゲン・エラスチンを破壊する。曇りの日でも届くため毎日の対策が重要。', PointBoxColor.rose),

  SectionTitleBlock('🛡️', '日焼け止めの指標'),
  TableBlock(
    ['指標', '対象', '測定方法', '表示'],
    [
      ['SPF', 'UV-B', '最小紅斑量（MED）の延長倍率', 'SPF1〜50+'],
      ['PA', 'UV-A', '最小即時黒化量（MPPD）', 'PA+〜PA++++'],
    ],
  ),
  PointBox('SPFの意味', 'SPF50 = 日焼け止めなしの50倍の時間まで紅斑を防げる。規定塗布量は2mg/cm²。実際の使用量が少ないと効果が下がる。', PointBoxColor.gold),

  SectionTitleBlock('☀️', 'UV防御成分の種類'),
  TableBlock(
    ['種類', '代表成分', '仕組み'],
    [
      ['紫外線散乱剤', '酸化チタン・酸化亜鉛', '物理的にUVを反射・散乱'],
      ['紫外線吸収剤', 'メトキシケイヒ酸エチルヘキシル・オキシベンゾン', '化学反応でUVを吸収・熱に変換'],
    ],
  ),

  SectionTitleBlock('🕐', '光老化のメカニズム'),
  FlowChartBlock('フォトエイジングの進行', [
    FlowItem('UV-A照射', '繰り返し皮膚に当たる', const Color(0xFFFFD700)),
    FlowItem('活性酸素（ROS）産生', '細胞にダメージ', const Color(0xFFFFB07C)),
    FlowItem('MMPs活性化', 'コラーゲン分解酵素が増加', const Color(0xFFFF6B9D)),
    FlowItem('コラーゲン・エラスチン分解', '真皮の構造が崩れる', const Color(0xFFFF4444)),
    FlowItem('しわ・たるみ・色素斑', '光老化の症状が現れる', const Color(0xFF5C3D5C)),
  ]),

  SectionTitleBlock('⚡', '活性酸素（ROS）と抗酸化'),
  PointBox('活性酸素とは', '酸素の不完全還元で生じる反応性の高い分子（スーパーオキシド・H₂O₂・ヒドロキシルラジカル等）。細胞を酸化損傷する。', PointBoxColor.rose),
  TableBlock(
    ['抗酸化成分', '種類', '特徴'],
    [
      ['SOD（体内）', '酵素', 'スーパーオキシドを解毒する体内防御システム'],
      ['ビタミンE（トコフェロール）', '脂溶性', '細胞膜の脂質過酸化を防ぐ'],
      ['ビタミンC（アスコルビン酸）', '水溶性', 'フリーラジカル消去・ビタミンEを再生'],
      ['CoQ10', '脂溶性', 'ミトコンドリアと細胞膜を保護'],
      ['ポリフェノール', '水溶性', '強力なフリーラジカル消去'],
    ],
  ),

  SectionTitleBlock('📊', '加齢による皮膚変化'),
  TableBlock(
    ['成分・機能', '変化', '結果'],
    [
      ['コラーゲン', '産生減少・架橋増加', 'しわ・硬化'],
      ['エラスチン', '変性・弾力低下', 'たるみ'],
      ['ヒアルロン酸', '量が減少', '乾燥・ハリ低下'],
      ['ターンオーバー', '遅延（28日→40〜50日）', 'くすみ・角質肥厚'],
      ['皮脂分泌', '低下（特に女性・閉経後）', '乾燥'],
    ],
  ),

  SectionTitleBlock('🌟', 'エイジングケアの基本戦略'),
  PointBox('UV対策（最重要）', '光老化を防ぐことが最も効果的なアンチエイジング。毎日のSPF+PA使用・物理的遮光の習慣化。', PointBoxColor.gold),
  PointBox('抗酸化', 'ビタミンC・E・CoQ10・ポリフェノールなどを化粧品・食事から摂取して活性酸素ダメージを軽減。', PointBoxColor.lavender),
  PointBox('保湿・バリア強化', 'セラミド・ヒアルロン酸・ペプチドで真皮・角層を補い保湿。バリア機能低下は老化を加速させる。', PointBoxColor.mint),
];
