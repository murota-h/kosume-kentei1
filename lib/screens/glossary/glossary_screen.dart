import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/glossary_data.dart';
import '../../models/glossary_term.dart';
import '../../providers/bookmark_provider.dart';
import '../../theme/app_theme.dart';

class GlossaryScreen extends ConsumerStatefulWidget {
  const GlossaryScreen({super.key});
  @override
  ConsumerState<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends ConsumerState<GlossaryScreen> {
  String _query = '';
  String _category = 'すべて';

  static const _categories = [
    'すべて', '皮膚科学', '成分・化学', '美容皮膚科学', '毛髪科学', '爪科学', '法律・規制',
  ];

  List<GlossaryTerm> get _filtered {
    return glossaryData.where((t) {
      final matchCat = _category == 'すべて' || t.category == _category;
      final matchQ = _query.isEmpty ||
          t.term.contains(_query) ||
          t.reading.contains(_query) ||
          t.definition.contains(_query);
      return matchCat && matchQ;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final bookmarks = ref.watch(bookmarkProvider);
    final filtered = _filtered;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('📚 用語集'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: Column(children: [
        _SearchBar(onChanged: (v) => setState(() => _query = v)),
        _CategoryTabs(
          categories: _categories,
          selected: _category,
          onSelected: (c) => setState(() => _category = c),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('${filtered.length}件',
                style: GoogleFonts.notoSansJp(
                    fontSize: 12,
                    color: AppColors.textMain.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w500)),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            itemCount: filtered.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final term = filtered[i];
              return _TermCard(
                term: term,
                isBookmarked: bookmarks.contains(term.term),
                onBookmark: () =>
                    ref.read(bookmarkProvider.notifier).toggle(term.term),
              );
            },
          ),
        ),
      ]),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const _SearchBar({required this.onChanged});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: '用語・よみがな・説明で検索',
            hintStyle: GoogleFonts.notoSansJp(
                fontSize: 13, color: AppColors.textMain.withValues(alpha: 0.4)),
            prefixIcon:
                const Icon(Icons.search, color: AppColors.rose, size: 20),
            filled: true,
            fillColor: AppColors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.roseLight),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
                  BorderSide(color: AppColors.roseLight.withValues(alpha: 0.6)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.rose, width: 1.5),
            ),
          ),
        ),
      );
}

class _CategoryTabs extends StatelessWidget {
  final List<String> categories;
  final String selected;
  final ValueChanged<String> onSelected;
  const _CategoryTabs(
      {required this.categories,
      required this.selected,
      required this.onSelected});

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 36,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            final c = categories[i];
            final isSelected = c == selected;
            return GestureDetector(
              onTap: () => onSelected(c),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color:
                      isSelected ? AppColors.rose : AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: isSelected
                          ? AppColors.rose
                          : AppColors.roseLight,
                      width: 1.2),
                ),
                child: Text(c,
                    style: GoogleFonts.notoSansJp(
                        fontSize: 12,
                        color: isSelected
                            ? AppColors.white
                            : AppColors.textMain,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w600)),
              ),
            );
          },
        ),
      );
}

class _TermCard extends StatefulWidget {
  final GlossaryTerm term;
  final bool isBookmarked;
  final VoidCallback onBookmark;
  const _TermCard(
      {required this.term,
      required this.isBookmarked,
      required this.onBookmark});
  @override
  State<_TermCard> createState() => _TermCardState();
}

class _TermCardState extends State<_TermCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: _expanded
                  ? AppColors.lavender
                  : AppColors.roseLight.withValues(alpha: 0.5),
              width: 1.2),
          boxShadow: [
            BoxShadow(
                color: AppColors.lavender.withValues(alpha: _expanded ? 0.2 : 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2))
          ],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Flexible(
                        child: Text(widget.term.term,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.zenMaruGothic(
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                color: AppColors.dark)),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.lavenderLight,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(widget.term.category,
                            style: GoogleFonts.notoSansJp(
                                fontSize: 10,
                                color: AppColors.lavender,
                                fontWeight: FontWeight.w700)),
                      ),
                    ]),
                    Text(widget.term.reading,
                        style: GoogleFonts.notoSansJp(
                            fontSize: 12,
                            color: AppColors.textMain.withValues(alpha: 0.75),
                            fontWeight: FontWeight.w400)),
                  ]),
            ),
            IconButton(
              icon: Icon(
                  widget.isBookmarked
                      ? Icons.bookmark
                      : Icons.bookmark_outline,
                  color: widget.isBookmarked
                      ? AppColors.gold
                      : AppColors.textMain.withValues(alpha: 0.55),
                  size: 22),
              onPressed: widget.onBookmark,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
            const SizedBox(width: 4),
            Icon(
                _expanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: AppColors.textMain.withValues(alpha: 0.65),
                size: 20),
          ]),
          if (_expanded) ...[
            const SizedBox(height: 10),
            const Divider(color: AppColors.roseLight, height: 1),
            const SizedBox(height: 10),
            Text(widget.term.definition,
                style: GoogleFonts.notoSansJp(
                    fontSize: 13.5,
                    height: 1.8,
                    color: AppColors.dark,
                    fontWeight: FontWeight.w400)),
          ],
        ]),
      ),
    );
  }
}
