import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/exam_tools_data.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_selector.dart';

/// Verified high-resolution handwritten Class 12 PCB notebook sheets stored offline.
const Map<String, String> _verifiedIllustratedSheets = {
  'bio12_ch04': 'assets/handwritten/bio12_ch04_dna.jpg',
  'chem12_ch02': 'assets/handwritten/chem12_ch02_cell.jpg',
  'phy12_ch01': 'assets/handwritten/phy12_ch01_dipole.jpg',
};

// Exact 6-colour notebook highlighter palette
const Color _hlYellow = Color(0xFFFEF08A); // Definitions & core concepts
const Color _hlGreen = Color(0xFFBBF7D0);  // NCERT important facts
const Color _hlPink = Color(0xFFFBCFE8);   // Headings & exam topics
const Color _hlBlue = Color(0xFFBFDBFE);   // Formulas, equations & terminology
const Color _hlOrange = Color(0xFFFED7AA); // Common mistakes & tricky concepts
const Color _hlRed = Color(0xFFFECACA);    // Critical warnings

class HandwrittenNotesScreen extends StatefulWidget {
  final AppState appState;

  const HandwrittenNotesScreen({super.key, required this.appState});

  @override
  State<HandwrittenNotesScreen> createState() => _HandwrittenNotesScreenState();
}

class _HandwrittenNotesScreenState extends State<HandwrittenNotesScreen> {
  BioSubject _subject = BioSubject.biology;

  @override
  Widget build(BuildContext context) {
    final chapters = chaptersForSubject(_subject);

    return Scaffold(
      appBar: AppBar(title: const Text('Handwritten Notes')),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          SubjectSelectorBar(
            selected: _subject,
            onChanged: (s) => setState(() => _subject = s),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: BioColors.surfaceElevatedDark,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: BioColors.borderDark),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.offline_pin_rounded,
                        color: BioColors.primary, size: 19),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Class 12 PCB Notebook Library · 100% Offline',
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _KeyChip('Pink: Heading', _hlPink),
                    _KeyChip('Yellow: Definition', _hlYellow),
                    _KeyChip('Green: NCERT Fact', _hlGreen),
                    _KeyChip('Blue: Formula', _hlBlue),
                    _KeyChip('Orange: Mistake', _hlOrange),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...chapters.map((ch) {
            final sheetAsset = _verifiedIllustratedSheets[ch.id];
            final pageCount = ch.topics.length + 1 + (sheetAsset != null ? 1 : 0);
            final bookmarked =
                widget.appState.handwrittenBookmarks.contains(ch.id);

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: sheetAsset != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            sheetAsset,
                            width: 50,
                            height: 64,
                            fit: BoxFit.cover,
                            cacheWidth: 160,
                          ),
                        )
                      : Container(
                          width: 50,
                          height: 64,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFCF4),
                            borderRadius: BorderRadius.circular(8),
                            border:
                                Border.all(color: _subject.color, width: 1.5),
                          ),
                          child: CustomPaint(
                            painter: _MiniRuledPainter(accent: _subject.color),
                            child: Center(
                              child: Text(
                                'Ch${ch.ncertNumber}',
                                style: TextStyle(
                                  color: _subject.color,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                        ),
                  title: Text(
                    ch.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 2),
                      Text(
                        '$pageCount notebook pages · Offline ready',
                        style: const TextStyle(fontSize: 12),
                      ),
                      if (sheetAsset != null) ...[
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: BioColors.primary.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            '★ Illustrated Handwritten Diagram Sheet',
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
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Bookmark chapter',
                        onPressed: () {
                          widget.appState.toggleHandwrittenBookmark(ch.id);
                          setState(() {});
                        },
                        icon: Icon(
                          bookmarked
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          color: bookmarked ? _subject.color : null,
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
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
                ),
              ),
            );
          }),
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
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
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
  final TransformationController _zoomCtrl = TransformationController();
  int _page = 0;
  bool _fullscreen = false;

  int get _hasSheet => widget.sheetAsset != null ? 1 : 0;
  int get _totalPages => _hasSheet + 1 + widget.chapter.topics.length;

  String _pageBookmarkKey(int idx) => '${widget.chapter.id}_p${idx + 1}';

  @override
  void dispose() {
    _pc.dispose();
    _zoomCtrl.dispose();
    super.dispose();
  }

  void _toggleDoubleTapZoom() {
    if (_zoomCtrl.value != Matrix4.identity()) {
      _zoomCtrl.value = Matrix4.identity();
    } else {
      _zoomCtrl.value = Matrix4.identity()..scaleByDouble(1.9, 1.9, 1, 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ch = widget.chapter;
    final pageKey = _pageBookmarkKey(_page);
    final isPageSaved = widget.appState.handwrittenBookmarks.contains(pageKey);

    return Scaffold(
      backgroundColor: BioColors.bgDark,
      appBar: _fullscreen
          ? null
          : AppBar(
              title: Text(
                '${ch.subject.label} · Ch ${ch.ncertNumber}',
                style: const TextStyle(fontSize: 16),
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
                    onPageChanged: (i) {
                      _zoomCtrl.value = Matrix4.identity();
                      setState(() => _page = i);
                    },
                    itemCount: _totalPages,
                    itemBuilder: (_, idx) {
                      // Page 0: Verified high-res handwritten diagram scan (if present)
                      if (widget.sheetAsset != null && idx == 0) {
                        return Padding(
                          padding: EdgeInsets.all(_fullscreen ? 2 : 8),
                          child: GestureDetector(
                            onDoubleTap: _toggleDoubleTapZoom,
                            child: InteractiveViewer(
                              transformationController: _zoomCtrl,
                              minScale: 0.9,
                              maxScale: 4.5,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  widget.sheetAsset!,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        );
                      }

                      final logicalIdx = idx - _hasSheet;
                      final isSummary = logicalIdx == 0;
                      return Padding(
                        padding: EdgeInsets.all(_fullscreen ? 4 : 8),
                        child: GestureDetector(
                          onDoubleTap: _toggleDoubleTapZoom,
                          child: InteractiveViewer(
                            transformationController: _zoomCtrl,
                            minScale: 0.9,
                            maxScale: 4.0,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFCF4),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.45),
                                    blurRadius: 16,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: CustomPaint(
                                painter: _NotebookPaperPainter(),
                                child: ListView(
                                  padding:
                                      const EdgeInsets.fromLTRB(46, 20, 14, 28),
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          '${ch.subject.label.toUpperCase()} · CH ${ch.ncertNumber}',
                                          style: const TextStyle(
                                            color: Color(0xFFB91C1C),
                                            fontSize: 11,
                                            fontWeight: FontWeight.w900,
                                            letterSpacing: 0.7,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          'Page ${idx + 1} / $_totalPages',
                                          style: const TextStyle(
                                            color: Color(0xFF475569),
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    if (isSummary)
                                      ..._buildSummaryPage(ch)
                                    else
                                      ..._buildTopicPage(
                                          ch, ch.topics[logicalIdx - 1]),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                if (!_fullscreen)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 10),
                    child: Row(
                      children: [
                        OutlinedButton(
                          onPressed: _page == 0
                              ? null
                              : () => _pc.previousPage(
                                  duration: const Duration(milliseconds: 220),
                                  curve: Curves.easeOut),
                          child: const Text('Prev'),
                        ),
                        const Spacer(),
                        Text(
                          'Page ${_page + 1} / $_totalPages',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const Spacer(),
                        FilledButton(
                          onPressed: _page + 1 >= _totalPages
                              ? null
                              : () => _pc.nextPage(
                                  duration: const Duration(milliseconds: 220),
                                  curve: Curves.easeOut),
                          style: FilledButton.styleFrom(
                            backgroundColor: ch.subject.color,
                            foregroundColor: Colors.black,
                          ),
                          child: const Text('Next'),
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
      _MarkerHeading(ch.title, _hlPink),
      const SizedBox(height: 12),
      _NotebookBox(
        title: '★ IMPORTANT FOR EXAM — QUICK REVISION',
        bg: _hlGreen,
        borderColor: const Color(0xFF15803D),
        children: ch.onePageSummary
            .map((line) => _InkBullet('→ $line', const Color(0xFF0F172A)))
            .toList(),
      ),
      if (formulas.isNotEmpty) ...[
        const SizedBox(height: 12),
        _NotebookBox(
          title: 'FORMULA BOX',
          bg: _hlBlue,
          borderColor: const Color(0xFF1D4ED8),
          children: formulas
              .map((f) => _InkBullet('${f.title}: ${f.formula}', const Color(0xFF1E3A8A), bold: true))
              .toList(),
        ),
      ],
      if (tricks.isNotEmpty) ...[
        const SizedBox(height: 12),
        _NotebookBox(
          title: 'MEMORY TRICKS',
          bg: _hlYellow,
          borderColor: const Color(0xFFB45309),
          children: tricks
              .map((m) => _InkBullet('${m.title}: ${m.mnemonic} — ${m.explanation}', const Color(0xFF111827)))
              .toList(),
        ),
      ],
    ];
  }

  List<Widget> _buildTopicPage(BioChapter ch, BioTopic t) {
    return [
      _MarkerHeading('Topic ${t.number}: ${t.title}', _hlPink),
      const SizedBox(height: 10),
      ...t.quickNotes.map((line) => _InkBullet('• $line', const Color(0xFF0F172A))),
      const SizedBox(height: 10),
      if (t.definitions.isNotEmpty) ...[
        _NotebookBox(
          title: 'REMEMBER THIS — DEFINITIONS',
          bg: _hlYellow,
          borderColor: const Color(0xFFCA8A04),
          children: t.definitions
              .map((d) => _InkBullet('${d.term}: ${d.meaning}', const Color(0xFF111827)))
              .toList(),
        ),
        const SizedBox(height: 10),
      ],
      if (t.examPoints.isNotEmpty) ...[
        _NotebookBox(
          title: '★ EXAM TIP & NCERT IMPORTANT',
          bg: _hlGreen,
          borderColor: const Color(0xFF15803D),
          children: t.examPoints
              .map((e) => _InkBullet('★ $e', const Color(0xFF14532D)))
              .toList(),
        ),
        const SizedBox(height: 10),
      ],
      if (t.commonMistakes.isNotEmpty) ...[
        _NotebookBox(
          title: 'COMMON MISTAKE / WARNING',
          bg: _hlOrange,
          borderColor: const Color(0xFFC2410C),
          children: t.commonMistakes
              .map((m) => _InkBullet('⚠ $m', const Color(0xFF7C2D12)))
              .toList(),
        ),
      ],
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: _hlRed.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Text(
          'Must Learn: Revise highlighted boxes before attempting the Mock Test!',
          style: TextStyle(
            color: Color(0xFF7F1D1D),
            fontSize: 12,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF1E3A8A),
          fontSize: 20,
          fontWeight: FontWeight.w900,
          height: 1.2,
          decoration: TextDecoration.underline,
          decorationColor: Color(0xFFBE185D),
          decorationThickness: 2,
        ),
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
        color: bg.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor, width: 1.4),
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
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          ...children,
        ],
      ),
    );
  }
}

class _InkBullet extends StatelessWidget {
  final String text;
  final Color color;
  final bool bold;
  const _InkBullet(this.text, this.color, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 14.5,
          height: 1.5,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
        ),
      ),
    );
  }
}

class _NotebookPaperPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = const Color(0xFF93C5FD).withValues(alpha: 0.45)
      ..strokeWidth = 1;
    for (double y = 34; y < size.height; y += 27) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }
    final marginPaint = Paint()
      ..color = const Color(0xFFEF4444).withValues(alpha: 0.55)
      ..strokeWidth = 1.4;
    canvas.drawLine(const Offset(36, 0), Offset(36, size.height), marginPaint);

    final holePaint = Paint()..color = const Color(0xFF17191F);
    for (double y = 62; y < size.height - 40; y += 116) {
      canvas.drawCircle(Offset(15, y), 6.5, holePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MiniRuledPainter extends CustomPainter {
  final Color accent;
  const _MiniRuledPainter({required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = accent.withValues(alpha: 0.28)
      ..strokeWidth = 1;
    for (double y = 12; y < size.height; y += 9) {
      canvas.drawLine(Offset(8, y), Offset(size.width - 6, y), p);
    }
    canvas.drawLine(
      const Offset(8, 0),
      Offset(8, size.height),
      Paint()
        ..color = Colors.red.withValues(alpha: 0.45)
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
