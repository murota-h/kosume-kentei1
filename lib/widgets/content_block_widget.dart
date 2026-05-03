import 'package:fl_chart/fl_chart.dart' as fl;
import 'package:flutter/material.dart';
import '../models/content_block.dart';
import '../theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class ContentBlockWidget extends StatelessWidget {
  final ContentBlock block;
  const ContentBlockWidget({super.key, required this.block});

  @override
  Widget build(BuildContext context) {
    return switch (block) {
      TextBlock b => _TextW(b),
      SectionTitleBlock b => _SectionTitleW(b),
      PointBox b => _PointBoxW(b),
      TableBlock b => _TableW(b),
      LayerDiagramBlock b => _LayerDiagramW(b),
      FlowChartBlock b => _FlowChartW(b),
      BarChartBlock b => _BarChartW(b),
    };
  }
}

class _TextW extends StatelessWidget {
  final TextBlock block;
  const _TextW(this.block);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: Text(block.text,
            style: GoogleFonts.notoSansJp(
                fontSize: 14.5,
                height: 1.9,
                color: AppColors.dark,
                fontWeight: FontWeight.w400)),
      );
}

class _SectionTitleW extends StatelessWidget {
  final SectionTitleBlock block;
  const _SectionTitleW(this.block);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 8),
        child: Row(children: [
          Text(block.emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(block.title,
                style: GoogleFonts.zenMaruGothic(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: AppColors.dark)),
          ),
        ]),
      );
}

Color _pointBoxBg(PointBoxColor c) => switch (c) {
      PointBoxColor.rose => AppColors.rosePale,
      PointBoxColor.gold => AppColors.goldLight,
      PointBoxColor.lavender => AppColors.lavenderLight,
      PointBoxColor.mint => AppColors.mintLight,
    };

Color _pointBoxBorder(PointBoxColor c) => switch (c) {
      PointBoxColor.rose => AppColors.rose,
      PointBoxColor.gold => AppColors.gold,
      PointBoxColor.lavender => AppColors.lavender,
      PointBoxColor.mint => AppColors.mint,
    };

class _PointBoxW extends StatelessWidget {
  final PointBox block;
  const _PointBoxW(this.block);
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _pointBoxBg(block.color),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _pointBoxBorder(block.color), width: 1.5),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(block.label,
              style: GoogleFonts.zenMaruGothic(
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  color: _pointBoxBorder(block.color))),
          const SizedBox(height: 4),
          Text(block.content,
              style: GoogleFonts.notoSansJp(
                  fontSize: 13.5,
                  height: 1.8,
                  color: AppColors.dark,
                  fontWeight: FontWeight.w400)),
        ]),
      );
}

class _TableW extends StatelessWidget {
  final TableBlock block;
  const _TableW(this.block);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Table(
            border: TableBorder.all(
                color: AppColors.roseLight.withValues(alpha: 0.5), width: 0.8),
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              TableRow(
                decoration: const BoxDecoration(color: AppColors.rose),
                children: block.headers
                    .map((h) => _cell(h, isHeader: true))
                    .toList(),
              ),
              ...block.rows.asMap().entries.map((e) => TableRow(
                    decoration: BoxDecoration(
                        color: e.key.isEven
                            ? AppColors.rosePale
                            : AppColors.white),
                    children: e.value.map((c) => _cell(c)).toList(),
                  )),
            ],
          ),
        ),
      );

  Widget _cell(String t, {bool isHeader = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        child: Text(t,
            style: GoogleFonts.notoSansJp(
                fontSize: 12.5,
                fontWeight: isHeader ? FontWeight.w700 : FontWeight.w500,
                color: isHeader ? AppColors.white : AppColors.dark,
                height: 1.5)),
      );
}

class _LayerDiagramW extends StatelessWidget {
  final LayerDiagramBlock block;
  const _LayerDiagramW(this.block);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(block.title,
              style: GoogleFonts.zenMaruGothic(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMain)),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Column(
              children: block.layers.map((l) => Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 14),
                    color: l.color,
                    child: Row(children: [
                      Container(
                        width: 32,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.6),
                          shape: BoxShape.circle,
                        ),
                        child: Text(l.number,
                            style: GoogleFonts.zenMaruGothic(
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                color: AppColors.dark)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l.title,
                                  style: GoogleFonts.zenMaruGothic(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.dark)),
                              Text(l.subtitle,
                                  style: GoogleFonts.notoSansJp(
                                      fontSize: 11.5,
                                      color: AppColors.dark
                                          .withValues(alpha: 0.85),
                                      fontWeight: FontWeight.w400)),
                            ]),
                      ),
                    ]),
                  )).toList(),
            ),
          ),
        ]),
      );
}

class _FlowChartW extends StatelessWidget {
  final FlowChartBlock block;
  const _FlowChartW(this.block);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(block.title,
              style: GoogleFonts.zenMaruGothic(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMain)),
          const SizedBox(height: 8),
          ...block.items.asMap().entries.map((e) => Column(children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: e.value.color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: e.value.color.withValues(alpha: 0.6),
                        width: 1.2),
                  ),
                  child: Row(children: [
                    Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: e.value.color, shape: BoxShape.circle),
                      child: Text('${e.key + 1}',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w900)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e.value.label,
                                style: GoogleFonts.zenMaruGothic(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.dark)),
                            if (e.value.subtitle != null)
                              Text(e.value.subtitle!,
                                  style: GoogleFonts.notoSansJp(
                                      fontSize: 11.5,
                                      color:
                                          AppColors.dark.withValues(alpha: 0.85),
                                      fontWeight: FontWeight.w400)),
                          ]),
                    ),
                  ]),
                ),
                if (e.key < block.items.length - 1)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Center(
                      child: Icon(Icons.arrow_downward,
                          size: 18,
                          color: AppColors.rose.withValues(alpha: 0.6)),
                    ),
                  ),
              ])),
        ]),
      );
}

class _BarChartW extends StatelessWidget {
  final BarChartBlock block;
  const _BarChartW(this.block);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(block.title,
              style: GoogleFonts.zenMaruGothic(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMain)),
          const SizedBox(height: 8),
          SizedBox(
            height: 160,
            child: fl.BarChart(fl.BarChartData(
              barGroups: block.items.asMap().entries.map((e) {
                return fl.BarChartGroupData(x: e.key, barRods: [
                  fl.BarChartRodData(
                    toY: e.value.value,
                    color: e.value.color,
                    width: 28,
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(6)),
                  )
                ]);
              }).toList(),
              titlesData: fl.FlTitlesData(
                leftTitles: fl.AxisTitles(
                    sideTitles: fl.SideTitles(
                        showTitles: true,
                        reservedSize: 36,
                        getTitlesWidget: (v, _) => Text(
                            '${v.toInt()}${block.unit}',
                            style: const TextStyle(
                                fontSize: 10, color: AppColors.textMain)))),
                bottomTitles: fl.AxisTitles(
                    sideTitles: fl.SideTitles(
                        showTitles: true,
                        getTitlesWidget: (v, _) {
                          final idx = v.toInt();
                          if (idx < 0 || idx >= block.items.length) {
                            return const SizedBox();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(block.items[idx].label,
                                style: GoogleFonts.notoSansJp(
                                    fontSize: 10,
                                    color: AppColors.textMain,
                                    fontWeight: FontWeight.w700)),
                          );
                        })),
                topTitles: const fl.AxisTitles(
                    sideTitles: fl.SideTitles(showTitles: false)),
                rightTitles: const fl.AxisTitles(
                    sideTitles: fl.SideTitles(showTitles: false)),
              ),
              borderData: fl.FlBorderData(show: false),
              gridData: fl.FlGridData(
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) => const fl.FlLine(
                      color: AppColors.roseLight, strokeWidth: 0.5)),
            )),
          ),
        ]),
      );
}
