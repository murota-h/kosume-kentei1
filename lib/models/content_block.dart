import 'package:flutter/material.dart';

sealed class ContentBlock {}

class TextBlock extends ContentBlock {
  final String text;
  TextBlock(this.text);
}

class SectionTitleBlock extends ContentBlock {
  final String emoji;
  final String title;
  SectionTitleBlock(this.emoji, this.title);
}

enum PointBoxColor { rose, gold, lavender, mint }

class PointBox extends ContentBlock {
  final String label;
  final String content;
  final PointBoxColor color;
  PointBox(this.label, this.content, this.color);
}

class TableBlock extends ContentBlock {
  final List<String> headers;
  final List<List<String>> rows;
  TableBlock(this.headers, this.rows);
}

class LayerItem {
  final Color color;
  final String number;
  final String title;
  final String subtitle;
  LayerItem(this.color, this.number, this.title, this.subtitle);
}

class LayerDiagramBlock extends ContentBlock {
  final String title;
  final List<LayerItem> layers;
  LayerDiagramBlock(this.title, this.layers);
}

class FlowItem {
  final String label;
  final String? subtitle;
  final Color color;
  FlowItem(this.label, this.subtitle, this.color);
}

class FlowChartBlock extends ContentBlock {
  final String title;
  final List<FlowItem> items;
  FlowChartBlock(this.title, this.items);
}

class ChartBarItem {
  final String label;
  final double value;
  final Color color;
  ChartBarItem(this.label, this.value, this.color);
}

class BarChartBlock extends ContentBlock {
  final String title;
  final List<ChartBarItem> items;
  final String unit;
  BarChartBlock(this.title, this.items, this.unit);
}
