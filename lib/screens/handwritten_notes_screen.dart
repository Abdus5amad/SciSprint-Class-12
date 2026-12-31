import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/handwritten_notebook_pages.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_selector.dart';
import '../widgets/tactile_components.dart';
import 'bio_handwritten_reader.dart';
import 'topic_detail_screen.dart';

/// Genuine scanned/photographed student handwritten notebook pages per chapter ID.
///
/// Intentionally empty until authentic handwritten source pages are added under
/// `assets/handwritten/`. No digitally generated or typeset pages are disguised
/// as handwriting.
const Map<String, List<String>> genuineHandwrittenPages = {};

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
    if (numStr == q ||
        paddedNum == q ||
        'ch $numStr' == q ||
        'chapter $paddedNum' == q ||
        'ch$numStr' == q) {
      return true;
    }
    return ch.topics.any((t) =>
        t.title.toLowerCase().contains(q) ||
        t.intro.toLowerCase().contains(q) ||
        t.quickNotes.any((n) => n.toLowerCase().contains(q)));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final allChapters = chaptersForSubject(_subject);
    final chapters = allChapters
        .where((ch) => _matchesSearch(ch, _searchQuery))
        .toList(growable: false);
    final isRuledReadySubject =
        _subject == BioSubject.biology || _subject == BioSubject.chemistry;
    final availableCount = isRuledReadySubject
        ? allChapters.length
        : allChapters
            .where((ch) => (genuineHandwrittenPages[ch.id]?.isNotEmpty ?? false))
            .length;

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
                          Icon(Icons.menu_book_rounded,
                              color: _subject.color, size: 20),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Class 12 PCB Handwritten Notes',
                              style: TextStyle(
                                fontSize: 13.5,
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
                              '$availableCount / ${allChapters.length} ready',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                color: _subject.color,
                                fontFeatures: const [
                                  FontFeature.tabularFigures()
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isRuledReadySubject
                            ? 'All ${allChapters.length} Class 12 NCERT ${_subject.label} chapters are available offline on warm-white ruled pages with pastel highlights & diagrams.'
                            : availableCount == 0
                                ? 'Genuine scanned notebook pages for ${_subject.label} are pending. Tap any chapter to open its verified Quick Notes.'
                                : 'Open any chapter with offline handwritten pages available.',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.4,
                          color: isDark
                              ? BioColors.textSecondaryDark
                              : BioColors.textSecondaryLight,
                        ),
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
                    final pages = genuineHandwrittenPages[ch.id] ?? const [];
                    final hasGenuinePages = pages.isNotEmpty;
                    final bookmarked =
                        widget.appState.handwrittenBookmarks.contains(ch.id);
                    final chapterLabel =
                        'CHAPTER ${ch.ncertNumber.toString().padLeft(2, '0')}';

                    final isBio = ch.subject == BioSubject.biology ||
                        ch.subject == BioSubject.chemistry;
                    final bioPageCount = isBio
                        ? buildChapterNotebookPages(ch).length
                        : 0;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: TactileScale(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => isBio
                                  ? BioHandwrittenReaderScreen(
                                      chapter: ch,
                                      appState: widget.appState,
                                    )
                                  : hasGenuinePages
                                      ? _GenuineScanReaderScreen(
                                          chapter: ch,
                                          pages: pages,
                                          appState: widget.appState,
                                        )
                                      : _PendingGenuineNotesScreen(
                                          chapter: ch,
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
                              if (hasGenuinePages)
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                    pages.first,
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
                                          .withValues(alpha: 0.55),
                                      width: 1.2,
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
                                      isBio
                                          ? '$bioPageCount ${bioPageCount == 1 ? 'page' : 'pages'} · Offline available'
                                          : hasGenuinePages
                                              ? '${pages.length} handwritten ${pages.length == 1 ? 'page' : 'pages'} · Offline available'
                                              : 'Handwritten scan pending · Quick Notes ready',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: isDark
                                            ? BioColors.textSecondaryDark
                                            : BioColors.textSecondaryLight,
                                      ),
                                    ),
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

/// Clean white, border-free reader strictly for genuine scanned handwritten pages.
class _GenuineScanReaderScreen extends StatefulWidget {
  final BioChapter chapter;
  final List<String> pages;
  final AppState appState;

  const _GenuineScanReaderScreen({
    required this.chapter,
    required this.pages,
    required this.appState,
  });

  @override
  State<_GenuineScanReaderScreen> createState() =>
      _GenuineScanReaderScreenState();
}

class _GenuineScanReaderScreenState extends State<_GenuineScanReaderScreen> {
  final PageController _pc = PageController();
  int _page = 0;
  bool _fullscreen = false;

  String _pageBookmarkKey(int idx) => '${widget.chapter.id}_p${idx + 1}';

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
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
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                overflow: TextOverflow.ellipsis,
              ),
              actions: [
                IconButton(
                  tooltip: 'Fullscreen',
                  onPressed: () => setState(() => _fullscreen = true),
                  icon: const Icon(Icons.fullscreen_rounded),
                ),
                IconButton(
                  tooltip: 'Bookmark this page',
                  onPressed: () {
                    widget.appState.toggleHandwrittenBookmark(pageKey);
                    setState(() {});
                  },
                  icon: Icon(
                    isPageSaved
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isPageSaved ? ch.subject.color : null,
                  ),
                ),
              ],
            ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pc,
                    onPageChanged: (i) => setState(() => _page = i),
                    itemCount: widget.pages.length,
                    itemBuilder: (_, idx) => _ZoomableScanPage(
                      key: ValueKey('scan_${ch.id}_$idx'),
                      assetPath: widget.pages[idx],
                    ),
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
                            child: Text(
                              '← Prev',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: _page == 0
                                    ? BioColors.textMutedDark
                                    : null,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          '${_page + 1} / ${widget.pages.length}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),
                        TactileScale(
                          onTap: _page + 1 >= widget.pages.length
                              ? null
                              : () => _pc.nextPage(
                                    duration: const Duration(milliseconds: 220),
                                    curve: Curves.easeOut,
                                  ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 9),
                            decoration: BoxDecoration(
                              color: _page + 1 >= widget.pages.length
                                  ? (isDark
                                      ? BioColors.surfaceElevatedDark
                                      : const Color(0xFFE6E8EC))
                                  : ch.subject.color,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Next →',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: _page + 1 >= widget.pages.length
                                    ? BioColors.textMutedDark
                                    : Colors.black,
                              ),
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
}

class _ZoomableScanPage extends StatefulWidget {
  final String assetPath;

  const _ZoomableScanPage({super.key, required this.assetPath});

  @override
  State<_ZoomableScanPage> createState() => _ZoomableScanPageState();
}

class _ZoomableScanPageState extends State<_ZoomableScanPage> {
  final TransformationController _ctrl = TransformationController();
  bool _isZoomed = false;

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(_onTransform);
  }

  void _onTransform() {
    final zoomed = _ctrl.value.getMaxScaleOnAxis() > 1.05;
    if (zoomed != _isZoomed && mounted) setState(() => _isZoomed = zoomed);
  }

  @override
  void dispose() {
    _ctrl.removeListener(_onTransform);
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onDoubleTap: () {
            if (_ctrl.value.getMaxScaleOnAxis() > 1.05) {
              _ctrl.value = Matrix4.identity();
            } else {
              _ctrl.value = Matrix4.identity()..scaleByDouble(2.0, 2.0, 1.0, 1.0);
            }
          },
          child: InteractiveViewer(
            transformationController: _ctrl,
            minScale: 1.0,
            maxScale: 4.5,
            child: Container(
              color: Colors.white,
              width: double.infinity,
              height: double.infinity,
              padding: const EdgeInsets.all(8),
              alignment: Alignment.center,
              child: Image.asset(
                widget.assetPath,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            ),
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
                child: const Text(
                  'Reset zoom',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Honest empty-state screen shown when genuine handwritten scans for a chapter
/// have not yet been supplied. Never fabricates handwriting; links directly to
/// the chapter's verified Quick Notes topics.
class _PendingGenuineNotesScreen extends StatelessWidget {
  final BioChapter chapter;
  final AppState appState;

  const _PendingGenuineNotesScreen({
    required this.chapter,
    required this.appState,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = chapter.subject.color;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Text(
          'Ch ${chapter.ncertNumber} · ${chapter.subject.shortLabel}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? BioColors.surfaceDark : BioColors.surfaceLight,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark ? BioColors.borderDark : BioColors.borderLight,
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.photo_library_outlined,
                      color: accent, size: 28),
                ),
                const SizedBox(height: 14),
                Text(
                  chapter.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Genuine handwritten scans for this chapter have not been added yet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? BioColors.textPrimaryDark
                        : BioColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Old digitally generated handwritten pages were removed. Add authentic scanned notebook pages to assets/handwritten/ to display them here with clean white full-screen zoom reading.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.45,
                    color: isDark
                        ? BioColors.textSecondaryDark
                        : BioColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'VERIFIED QUICK NOTES AVAILABLE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.7,
              color: accent,
            ),
          ),
          const SizedBox(height: 8),
          ...chapter.topics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TactileScale(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => TopicDetailScreen(
                        topic: topic,
                        appState: appState,
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color:
                        isDark ? BioColors.surfaceDark : BioColors.surfaceLight,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color:
                          isDark ? BioColors.borderDark : BioColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: accent.withValues(alpha: 0.16),
                        child: Text(
                          '${topic.number}',
                          style: TextStyle(
                            color: accent,
                            fontWeight: FontWeight.w800,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              topic.title,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${topic.estimatedMinutes} min read · Verified NCERT notes',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: isDark
                                    ? BioColors.textSecondaryDark
                                    : BioColors.textSecondaryLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
