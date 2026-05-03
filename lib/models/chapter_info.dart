import 'content_block.dart';

class ChapterInfo {
  final int number;
  final String title;
  final String emoji;
  final String description;
  final List<ContentBlock> Function() contentBuilder;

  const ChapterInfo({
    required this.number,
    required this.title,
    required this.emoji,
    required this.description,
    required this.contentBuilder,
  });
}
