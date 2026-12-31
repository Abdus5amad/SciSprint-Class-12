import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/exam_tools_data.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_selector.dart';
import '../widgets/tactile_components.dart';

/// Verified high-resolution handwritten Class 12 PCB diagram sheets bundled offline.
const Map<String, String> _verifiedIllustratedSheets = {
  'bio12_ch04': 'assets/handwritten/bio12_ch04_dna.jpg',
  'chem12_ch02': 'assets/handwritten/chem12_ch02_cell.jpg',
  'phy12_ch01': 'assets/handwritten/phy12_ch01_dipole.jpg',
};

/// Subject-specific 6-colour highlighting legend entries.
List<(String, Color)> _legendForSubject(BioSubject subject) => switch (subject) {
      BioSubject.biology => const [
          ('Pink: Key Concepts', NotebookPaperTokens.highlightPink),
          ('Yellow: Definitions', NotebookPaperTokens.highlightYellow),
          ('Green: Structures & Processes', NotebookPaperTokens.highlightGreen),
          ('Blue: Important Facts', NotebookPaperTokens.highlightBlue),
          ('Orange: Common Mistakes', NotebookPaperTokens.highlightOrange),
          ('Purple: Molecules & Genetics', NotebookPaperTokens.highlightPurple),
        ],
      BioSubject.chemistry => const [
          ('Pink: Key Concepts', NotebookPaperTokens.highlightPink),
          ('Yellow: Definitions', NotebookPaperTokens.highlightYellow),
          ('Green: Reactions & Processes', NotebookPaperTokens.highlightGreen),
          ('Blue: Formulas & Equations', NotebookPaperTokens.highlightBlue),
          ('Orange: Conditions & Mistakes', NotebookPaperTokens.highlightOrange),
          ('Purple: Important Reagents', NotebookPaperTokens.highlightPurple),
        ],
      BioSubject.physics => const [
          ('Pink: Key Concepts', NotebookPaperTokens.highlightPink),
          ('Yellow: Definitions', NotebookPaperTokens.highlightYellow),
          ('Green: Physical Principles', NotebookPaperTokens.highlightGreen),
          ('Blue: Laws & Formulas', NotebookPaperTokens.highlightBlue),
          ('Orange: Common Mistakes', NotebookPaperTokens.highlightOrange),
          ('Purple: Derivations & Results', NotebookPaperTokens.highlightPurple),
        ],
    };

class HandwrittenNotesScreen extends StatefulWidget {
  final AppState appState;

  const HandwrittenNotesScreen({super.key, required this.appState});

  @override
  State<HandwrittenNotesScreen> createState() => _HandwrittenNotesScreenState();
}

class _HandwrittenNotesScreenState extends State<HandwrittenNotesScreen> {
  final ScrollController _scrollCtrl = ScrollController();
  final TextEditingController _searchCtrl = TextEditingController();
  BioSubject _subject = BioSubject.biology;
  String _searchQuery = '';

  @override
  void dispose() {
    _scrollCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onSubjectChanged(BioSubject next) {
    if (next == _subject) return;
    setState(() {
      _subject = next;
      _searchQuery = '';
      _searchCtrl.clear();
    });
    if (_scrollCtrl.hasClients) {
      _scrollCtrl.jumpTo(0);
    }
  }

  bool _matchesSearch(BioChapter ch, String rawQuery) {
    final q = rawQuery.trim().toLowerCase();
    if (q.isEmpty) return true;
    final numStr = ch.ncertNumber.toString();
    final paddedNum = numStr.padLeft(2, '0');
    if (ch.title.toLowerCase().contains(q)) return true;
    if (ch.subtitle.toLowerCase().contains(q)) return true;
    if (numStr == q || paddedNum == q || 'ch $numStr' == q || 'chapter $paddedNum' == q || 'ch$numStr' == q) {
      return true;
    }
    return ch.topics.any((t) =>
        t.title.toLowerCase().contains(q) ||
        t.intro.toLowerCase().contains(q) ||
        t.quickNotes.any((n) => n.toLowerCase().contains(q)) ||
        t.definitions.any((d) =>
            d.term.toLowerCase().contains(q) ||
            d.meaning.toLowerCase().contains(q)));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final allChapters = chaptersForSubject(_subject);
    final chapters = allChapters
        .where((ch) => _matchesSearch(ch, _searchQuery))
        .toList(growable: false);
    final legend = _legendForSubject(_subject);

    return Scaffold(
      appBar: AppBar(title: const Text('Handwritten Notes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
            child: Column(
              children: [
                SubjectSelectorBar(
                  selected: _subject,
                  onChanged: _onSubjectChanged,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _searchCtrl,
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: 'Search ${_subject.label} chapters...',
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    isDense: true,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              key: ValueKey('hw_list_${_subject.code}'),
              controller: _scrollCtrl,
              padding: const EdgeInsets.fromLTRB(14, 2, 14, 28),
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark
                        ? BioColors.surfaceElevatedDark
                        : BioColors.surfaceLight,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isDark
                          ? BioColors.borderDark
                          : BioColors.borderLight,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.edit_note_rounded,
                              color: _subject.color, size: 20),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Class 12 PCB Handwritten Study Notes',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: _subject.color.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '${allChapters.length} chapters',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                color: _subject.color,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_subject.label} highlighting key · Offline available',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: isDark
                              ? BioColors.textSecondaryDark
                              : BioColors.textSecondaryLight,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: legend
                            .map((item) => _KeyChip(item.$1, item.$2))
                            .toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                if (chapters.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 40,
                          color: isDark
                              ? BioColors.textMutedDark
                              : BioColors.textMutedLight,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'No matching ${_subject.label} chapters found.',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Try searching by chapter number, title, or topic.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: isDark
                                ? BioColors.textSecondaryDark
                                : BioColors.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ...chapters.map((ch) {
                    final sheetAsset = _verifiedIllustratedSheets[ch.id];
                    final pageCount =
                        ch.topics.length + 1 + (sheetAsset != null ? 1 : 0);
                    final bookmarked =
                        widget.appState.handwrittenBookmarks.contains(ch.id);
                    final chapterLabel =
                        'CHAPTER ${ch.ncertNumber.toString().padLeft(2, '0')}';

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: TactileScale(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => _NotebookReaderScreen(
                                chapter: ch,
                                sheetAsset: sheetAsset,
                                appState: widget.appState,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark
                                ? BioColors.surfaceDark
                                : BioColors.surfaceLight,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isDark
                                  ? BioColors.borderDark
                                  : BioColors.borderLight,
                            ),
                          ),
                          child: Row(
                            children: [
                              if (sheetAsset != null)
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                    sheetAsset,
                                    width: 54,
                                    height: 70,
                                    fit: BoxFit.cover,
                                    cacheWidth: 160,
                                  ),
                                )
                              else
                                Container(
                                  width: 54,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? BioColors.surfaceElevatedDark
                                        : const Color(0xFFF3F4F6),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: _subject.color
                                          .withValues(alpha: 0.65),
                                      width: 1.3,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'CH',
                                        style: TextStyle(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.8,
                                          color: _subject.color
                                              .withValues(alpha: 0.85),
                                        ),
                                      ),
                                      Text(
                                        ch.ncertNumber
                                            .toString()
                                            .padLeft(2, '0'),
                                        style: TextStyle(
                                          fontSize: 19,
                                          fontWeight: FontWeight.w900,
                                          color: _subject.color,
                                          fontFeatures: const [
                                            FontFeature.tabularFigures()
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      chapterLabel,
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.7,
                                        color: _subject.color,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      ch.title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.5,
                                        height: 1.25,
                                        color: isDark
                                            ? Colors.white
                                            : BioColors.textPrimaryLight,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      '$pageCount handwritten ${pageCount == 1 ? 'page' : 'pages'} · Offline available',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: isDark
                                            ? BioColors.textSecondaryDark
                                            : BioColors.textSecondaryLight,
                                      ),
                                    ),
                                    if (sheetAsset != null) ...[
                                      const SizedBox(height: 5),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 2.5),
                                        decoration: BoxDecoration(
                                          color: BioColors.primary
                                              .withValues(alpha: 0.16),
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: const Text(
                                          'Diagram included · Illustrated revision notes',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                            color: BioColors.primary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Bookmark chapter',
                                onPressed: () {
                                  widget.appState
                                      .toggleHandwrittenBookmark(ch.id);
                                  setState(() {});
                                },
                                icon: Icon(
                                  bookmarked
                                      ? Icons.bookmark_rounded
                                      : Icons.bookmark_border_rounded,
                                  color: bookmarked ? _subject.color : null,
                                ),
                              ),
                              const Icon(Icons.chevron_right_rounded, size: 20),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyChip extends StatelessWidget {
  final String text;
  final Color bg;
  const _KeyChip(this.text, this.bg);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF111827),
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _NotebookReaderScreen extends StatefulWidget {
  final BioChapter chapter;
  final String? sheetAsset;
  final AppState appState;

  const _NotebookReaderScreen({
    required this.chapter,
    required this.sheetAsset,
    required this.appState,
  });

  @override
  State<_NotebookReaderScreen> createState() => _NotebookReaderScreenState();
}

class _NotebookReaderScreenState extends State<_NotebookReaderScreen> {
  final PageController _pc = PageController();
  final TextEditingController _searchCtrl = TextEditingController();
  int _page = 0;
  bool _fullscreen = false;
  bool _showSearch = false;

  int get _hasSheet => widget.sheetAsset != null ? 1 : 0;
  int get _totalPages => _hasSheet + 1 + widget.chapter.topics.length;

  String _pageBookmarkKey(int idx) => '${widget.chapter.id}_p${idx + 1}';

  @override
  void dispose() {
    _pc.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _jumpToSearch(String query) {
    final q = query.trim().toLowerCase();
    if (q.length < 2) return;
    final ch = widget.chapter;
    final topicMatch = ch.topics.indexWhere((t) {
      return t.title.toLowerCase().contains(q) ||
          t.quickNotes.any((n) => n.toLowerCase().contains(q)) ||
          t.definitions.any((d) =>
              d.term.toLowerCase().contains(q) ||
              d.meaning.toLowerCase().contains(q));
    });
    if (topicMatch >= 0) {
      final targetPage = _hasSheet + 1 + topicMatch;
      _pc.animateToPage(
        targetPage,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _copyCurrentPage() async {
    final ch = widget.chapter;
    final buf = StringBuffer()
      ..writeln(
          '${ch.subject.label} · Chapter ${ch.ncertNumber.toString().padLeft(2, '0')}: ${ch.title}')
      ..writeln('Page ${_page + 1} / $_totalPages')
      ..writeln('—');

    final logicalIdx = _page - _hasSheet;
    if (widget.sheetAsset != null && _page == 0) {
      buf.writeln('Illustrated Handwritten Diagram Sheet (offline available)');
    } else if (logicalIdx == 0) {
      buf.writeln('Quick Revision Summary:');
      for (final line in ch.onePageSummary) {
        buf.writeln('→ $line');
      }
    } else {
      final t = ch.topics[logicalIdx - 1];
      buf.writeln('Topic ${t.number}: ${t.title}');
      for (final n in t.quickNotes) {
        buf.writeln('→ $n');
      }
    }
    buf.writeln('\n— BioSprint 12 (Class 12 PCB)');
    await Clipboard.setData(ClipboardData(text: buf.toString()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Note page copied — ready to share!'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ch = widget.chapter;
    final pageKey = _pageBookmarkKey(_page);
    final isPageSaved = widget.appState.handwrittenBookmarks.contains(pageKey);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? BioColors.bgDark : BioColors.bgLight,
      appBar: _fullscreen
          ? null
          : AppBar(
              titleSpacing: 0,
              title: Text(
                'Ch ${ch.ncertNumber} · ${ch.subject.shortLabel}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              actions: [
                IconButton(
                  tooltip: 'Search in chapter',
                  visualDensity: VisualDensity.compact,
                  onPressed: () => setState(() => _showSearch = !_showSearch),
                  icon: Icon(
                    _showSearch ? Icons.close_rounded : Icons.search_rounded,
                    size: 21,
                  ),
                ),
                IconButton(
                  tooltip: 'Copy / share page',
                  visualDensity: VisualDensity.compact,
                  onPressed: _copyCurrentPage,
                  icon: const Icon(Icons.share_outlined, size: 19),
                ),
                IconButton(
                  tooltip: 'Fullscreen',
                  visualDensity: VisualDensity.compact,
                  onPressed: () => setState(() => _fullscreen = true),
                  icon: const Icon(Icons.fullscreen_rounded, size: 21),
                ),
                IconButton(
                  tooltip: 'Bookmark this page',
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    widget.appState.toggleHandwrittenBookmark(pageKey);
                    setState(() {});
                  },
                  icon: Icon(
                    isPageSaved
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isPageSaved ? ch.subject.color : null,
                    size: 21,
                  ),
                ),
              ],
            ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                if (!_fullscreen)
                  AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    child: _showSearch
                        ? Padding(
                            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
                            child: TextField(
                              controller: _searchCtrl,
                              autofocus: true,
                              onChanged: _jumpToSearch,
                              decoration: InputDecoration(
                                hintText: 'Jump to topic or term...',
                                prefixIcon:
                                    const Icon(Icons.search_rounded, size: 19),
                                suffixIcon: _searchCtrl.text.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.clear_rounded,
                                            size: 18),
                                        onPressed: () {
                                          _searchCtrl.clear();
                                          setState(() {});
                                        },
                                      )
                                    : null,
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 9),
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                Expanded(
                  child: PageView.builder(
                    controller: _pc,
                    onPageChanged: (i) => setState(() => _page = i),
                    itemCount: _totalPages,
                    itemBuilder: (_, idx) {
                      if (widget.sheetAsset != null && idx == 0) {
                        return _ZoomablePage(
                          key: ValueKey('sheet_${ch.id}'),
                          maxScale: 4.5,
                          child: Container(
                            color: NotebookPaperTokens.paperWarm,
                            alignment: Alignment.topCenter,
                            child: SingleChildScrollView(
                              child: Image.asset(
                                widget.sheetAsset!,
                                width: double.infinity,
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                        );
                      }

                      final logicalIdx = idx - _hasSheet;
                      final isSummary = logicalIdx == 0;
                      return _ZoomablePage(
                        key: ValueKey('page_${ch.id}_$idx'),
                        maxScale: 4.0,
                        child: Container(
                          width: double.infinity,
                          color: NotebookPaperTokens.paperWarm,
                          child: ListView(
                            padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
                            children: [
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        '${ch.subject.label.toUpperCase()} · CHAPTER ${ch.ncertNumber.toString().padLeft(2, '0')}',
                                        style: const TextStyle(
                                          fontFamily: NotebookPaperTokens
                                              .handwritingFamily,
                                          color: Color(0xFFBE185D),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.4,
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        'Page ${idx + 1} / $_totalPages',
                                        style: const TextStyle(
                                          color: Color(0xFF475569),
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                          fontFeatures: [
                                            FontFeature.tabularFigures()
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    height: 1.4,
                                    color: NotebookPaperTokens.headerCoral
                                        .withValues(alpha: 0.8),
                                  ),
                                  const SizedBox(height: 2.5),
                                  Container(
                                    height: 0.9,
                                    color: NotebookPaperTokens.headerCoral
                                        .withValues(alpha: 0.45),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              if (isSummary)
                                ..._buildSummaryPage(ch)
                              else
                                ..._buildTopicPage(
                                    ch, ch.topics[logicalIdx - 1]),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                if (!_fullscreen)
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    decoration: BoxDecoration(
                      color: isDark
                          ? BioColors.surfaceDark
                          : BioColors.surfaceLight,
                      border: Border(
                        top: BorderSide(
                          color: isDark
                              ? BioColors.borderDark
                              : BioColors.borderLight,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TactileScale(
                          onTap: _page == 0
                              ? null
                              : () => _pc.previousPage(
                                    duration: const Duration(milliseconds: 220),
                                    curve: Curves.easeOut,
                                  ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 9),
                            decoration: BoxDecoration(
                              color: _page == 0
                                  ? Colors.transparent
                                  : (isDark
                                      ? BioColors.surfaceElevatedDark
                                      : const Color(0xFFF0F1F4)),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.arrow_back_rounded,
                                  size: 16,
                                  color: _page == 0
                                      ? BioColors.textMutedDark
                                      : null,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Prev',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: _page == 0
                                        ? BioColors.textMutedDark
                                        : null,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          '${_page + 1} / $_totalPages',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),
                        TactileScale(
                          onTap: _page + 1 >= _totalPages
                              ? null
                              : () => _pc.nextPage(
                                    duration: const Duration(milliseconds: 220),
                                    curve: Curves.easeOut,
                                  ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 9),
                            decoration: BoxDecoration(
                              color: _page + 1 >= _totalPages
                                  ? (isDark
                                      ? BioColors.surfaceElevatedDark
                                      : const Color(0xFFE6E8EC))
                                  : ch.subject.color,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Next',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: _page + 1 >= _totalPages
                                        ? BioColors.textMutedDark
                                        : Colors.black,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 16,
                                  color: _page + 1 >= _totalPages
                                      ? BioColors.textMutedDark
                                      : Colors.black,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            if (_fullscreen)
              Positioned(
                top: 12,
                right: 12,
                child: IconButton.filled(
                  tooltip: 'Exit fullscreen',
                  onPressed: () => setState(() => _fullscreen = false),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black.withValues(alpha: 0.72),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.fullscreen_exit_rounded),
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSummaryPage(BioChapter ch) {
    final formulas = formulaBankItems
        .where((f) =>
            f.subject == ch.subject &&
            f.chapter.startsWith('Ch ${ch.ncertNumber}'))
        .toList();
    final tricks = memoryTricksItems
        .where((m) =>
            m.subject == ch.subject &&
            m.chapter.startsWith('Ch ${ch.ncertNumber}'))
        .toList();

    return [
      _MarkerHeading(ch.title, NotebookPaperTokens.highlightYellow),
      const SizedBox(height: 14),
      const _SectionMarker(
        label: '★ Quick Revision Summary',
        bg: NotebookPaperTokens.highlightGreen,
        fg: Color(0xFF14532D),
      ),
      const SizedBox(height: 8),
      ...ch.onePageSummary.map((line) => _RuledBullet(line)),
      if (formulas.isNotEmpty) ...[
        const SizedBox(height: 14),
        _NotebookBox(
          title: 'FORMULAS & EQUATIONS',
          bg: NotebookPaperTokens.formulaBoxBg,
          borderColor: const Color(0xFF1D4ED8),
          children: formulas
              .map((f) => _HandwrittenBoxLine('${f.title}: ${f.formula}',
                  color: const Color(0xFF0F2942), bold: true))
              .toList(),
        ),
      ],
      if (tricks.isNotEmpty) ...[
        const SizedBox(height: 12),
        _NotebookBox(
          title: '💡 REMEMBER — MEMORY TRICKS',
          bg: NotebookPaperTokens.highlightYellow.withValues(alpha: 0.72),
          borderColor: const Color(0xFFB45309),
          children: tricks
              .map((m) => _HandwrittenBoxLine(
                  '${m.title}: ${m.mnemonic} — ${m.explanation}',
                  color: const Color(0xFF713F12)))
              .toList(),
        ),
      ],
    ];
  }

  List<Widget> _buildTopicPage(BioChapter ch, BioTopic t) {
    final sectionBg = switch (ch.subject) {
      BioSubject.chemistry => NotebookPaperTokens.highlightBlue,
      BioSubject.physics => NotebookPaperTokens.highlightPurple,
      BioSubject.biology => NotebookPaperTokens.highlightGreen,
    };
    final sectionFg = switch (ch.subject) {
      BioSubject.chemistry => const Color(0xFF0C4A6E),
      BioSubject.physics => const Color(0xFF4C1D95),
      BioSubject.biology => const Color(0xFF14532D),
    };

    return [
      _MarkerHeading(
        'Topic ${t.number}: ${t.title}',
        NotebookPaperTokens.highlightYellow,
      ),
      const SizedBox(height: 12),
      _SectionMarker(label: '★ Key Points', bg: sectionBg, fg: sectionFg),
      const SizedBox(height: 8),
      ...t.quickNotes.map((line) => _RuledBullet(line)),
      if (t.definitions.isNotEmpty) ...[
        const SizedBox(height: 12),
        _NotebookBox(
          title: 'DEFINITIONS TO REMEMBER',
          bg: NotebookPaperTokens.formulaBoxBg,
          borderColor: const Color(0xFF1E3A8A),
          children: t.definitions
              .map((d) => _HandwrittenBoxLine(
                    '• ${d.term}: ${d.meaning}',
                    color: NotebookPaperTokens.inkBlack,
                  ))
              .toList(),
        ),
      ],
      if (t.examPoints.isNotEmpty) ...[
        const SizedBox(height: 12),
        _NotebookBox(
          title: '★ EXAM TIP — NCERT IMPORTANT',
          bg: NotebookPaperTokens.highlightPink.withValues(alpha: 0.72),
          borderColor: const Color(0xFF831843),
          children: t.examPoints
              .map((e) =>
                  _HandwrittenBoxLine('★ $e', color: const Color(0xFF831843)))
              .toList(),
        ),
      ],
      if (t.commonMistakes.isNotEmpty) ...[
        const SizedBox(height: 12),
        _NotebookBox(
          title: '⚠ COMMON MISTAKE / WARNING',
          bg: NotebookPaperTokens.highlightOrange.withValues(alpha: 0.75),
          borderColor: const Color(0xFFC2410C),
          children: t.commonMistakes
              .map((m) =>
                  _HandwrittenBoxLine('⚠ $m', color: const Color(0xFF7C2D12)))
              .toList(),
        ),
      ],
    ];
  }
}

class _MarkerHeading extends StatelessWidget {
  final String text;
  final Color bg;
  const _MarkerHeading(this.text, this.bg);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: NotebookPaperTokens.handwritingFamily,
          color: NotebookPaperTokens.inkBlack,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 1.25,
          decoration: TextDecoration.underline,
          decorationColor: NotebookPaperTokens.inkTermUnderline,
          decorationThickness: 1.6,
        ),
      ),
    );
  }
}

class _SectionMarker extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _SectionMarker({
    required this.label,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3.5),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: NotebookPaperTokens.handwritingFamily,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: fg,
          ),
        ),
      ),
    );
  }
}

class _RuledBullet extends StatelessWidget {
  final String text;
  const _RuledBullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 1),
            child: Text(
              '→ ',
              style: TextStyle(
                color: Color(0xFFDC2626),
                fontWeight: FontWeight.w800,
                fontSize: 16,
                height: 1.75,
              ),
            ),
          ),
          Expanded(
            child: NotebookRuledText(
              text: text,
              fontSize: 16,
              lineHeight: 1.75,
              color: NotebookPaperTokens.inkCharcoal,
            ),
          ),
        ],
      ),
    );
  }
}

class _NotebookBox extends StatelessWidget {
  final String title;
  final Color bg;
  final Color borderColor;
  final List<Widget> children;

  const _NotebookBox({
    required this.title,
    required this.bg,
    required this.borderColor,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor, width: 1.35),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: borderColor,
              fontSize: 11.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.45,
            ),
          ),
          const SizedBox(height: 6),
          ...children,
        ],
      ),
    );
  }
}

class _HandwrittenBoxLine extends StatelessWidget {
  final String text;
  final Color color;
  final bool bold;
  const _HandwrittenBoxLine(this.text, {required this.color, this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: NotebookPaperTokens.handwritingFamily,
          color: color,
          fontSize: 15.5,
          height: 1.45,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
    );
  }
}

class _ZoomablePage extends StatefulWidget {
  final Widget child;
  final double maxScale;

  const _ZoomablePage({
    super.key,
    required this.child,
    this.maxScale = 4.0,
  });

  @override
  State<_ZoomablePage> createState() => _ZoomablePageState();
}

class _ZoomablePageState extends State<_ZoomablePage> {
  final TransformationController _ctrl = TransformationController();
  bool _isZoomed = false;

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(_onTransform);
  }

  void _onTransform() {
    final zoomed = _ctrl.value.getMaxScaleOnAxis() > 1.05;
    if (zoomed != _isZoomed && mounted) {
      setState(() => _isZoomed = zoomed);
    }
  }

  @override
  void dispose() {
    _ctrl.removeListener(_onTransform);
    _ctrl.dispose();
    super.dispose();
  }

  void _toggleZoom() {
    if (_ctrl.value.getMaxScaleOnAxis() > 1.05) {
      _ctrl.value = Matrix4.identity();
    } else {
      _ctrl.value = Matrix4.identity()..scaleByDouble(1.9, 1.9, 1.0, 1.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onDoubleTap: _toggleZoom,
          child: InteractiveViewer(
            transformationController: _ctrl,
            minScale: 1.0,
            maxScale: widget.maxScale,
            panEnabled: true,
            scaleEnabled: true,
            child: widget.child,
          ),
        ),
        if (_isZoomed)
          Positioned(
            top: 12,
            left: 12,
            child: TactileScale(
              onTap: () => _ctrl.value = Matrix4.identity(),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.zoom_out_map_rounded,
                        size: 15, color: Colors.white),
                    SizedBox(width: 4),
                    Text(
                      'Reset zoom',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
