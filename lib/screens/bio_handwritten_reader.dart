import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../widgets/bio_chem_diagrams.dart';
import '../widgets/bio_diagram.dart';
import '../widgets/subject_term_highlighter.dart';
import '../widgets/tactile_components.dart';

const String _kHandFont = 'Kalam';
const Color _kPaperWarm = Color(0xFFFFFEF9);
const Color _kRuledLine = Color(0xFFD6E4F0);
const Color _kMarginCoral = Color(0xFFFCA5A5);
const Color _kInkBlack = Color(0xFF161A1E);
const Color _kInkCharcoal = Color(0xFF1E242B);
const Color _kHighlightYellow = Color(0xFFFEF08A);
const Color _kHighlightPeach = Color(0xFFFED7AA);
const Color _kHighlightPink = Color(0xFFFBCFE8);
const Color _kHighlightGreen = Color(0xFFBBF7D0);
const Color _kHighlightBlue = Color(0xFFBAE6FD);
const Color _kFormulaBoxBg = Color(0xFFEFF6FF);

/// Reference-style handwritten notebook reader for **Class 12 Biology (Ch 01–13)**
/// and **Class 12 Chemistry (Ch 01–10)**.
///
/// Scroll physics fix: `SingleChildScrollView` wraps the entire rounded warm-white
/// paper sheet so the paper, margin rules, headings, handwriting, and diagrams
/// all move up and down smoothly together.
class BioHandwrittenReaderScreen extends StatefulWidget {
  final BioChapter chapter;
  final AppState appState;

  const BioHandwrittenReaderScreen({
    super.key,
    required this.chapter,
    required this.appState,
  });

  @override
  State<BioHandwrittenReaderScreen> createState() =>
      _BioHandwrittenReaderScreenState();
}

class _BioHandwrittenReaderScreenState
    extends State<BioHandwrittenReaderScreen> {
  final PageController _pc = PageController();
  final TextEditingController _searchCtrl = TextEditingController();
  int _page = 0;
  bool _fullscreen = false;
  bool _showSearch = false;

  int get _totalPages => 1 + widget.chapter.topics.length;

  String _pageBookmarkKey(int idx) => '${widget.chapter.id}_hw_p${idx + 1}';

  Color get _accent => widget.chapter.subject == BioSubject.chemistry
      ? const Color(0xFF06B6D4)
      : const Color(0xFF34D37B);

  @override
  void dispose() {
    _pc.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _jumpToSearch(String query) {
    final q = query.trim().toLowerCase();
    if (q.length < 2) return;
    final idx = widget.chapter.topics.indexWhere((t) =>
        t.title.toLowerCase().contains(q) ||
        t.intro.toLowerCase().contains(q) ||
        t.quickNotes.any((n) => n.toLowerCase().contains(q)) ||
        t.definitions.any((d) =>
            d.term.toLowerCase().contains(q) ||
            d.meaning.toLowerCase().contains(q)));
    if (idx >= 0) {
      _pc.animateToPage(
        idx + 1,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _copyPage() async {
    final ch = widget.chapter;
    final buf = StringBuffer()
      ..writeln('${ch.title} (Class 12 ${ch.subject.label} · NCERT)')
      ..writeln('Page ${_page + 1} / $_totalPages')
      ..writeln('—');

    if (_page == 0) {
      for (final line in ch.onePageSummary) {
        buf.writeln('→ $line');
      }
    } else {
      final t = ch.topics[_page - 1];
      buf
        ..writeln(t.title)
        ..writeln(t.intro);
      for (final n in t.quickNotes) {
        buf.writeln('→ $n');
      }
    }
    buf.writeln('\n— BioSprint 12');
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
    final isSaved = widget.appState.handwrittenBookmarks.contains(pageKey);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _fullscreen
          ? null
          : AppBar(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              elevation: 0,
              titleSpacing: 0,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    ch.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Page ${_page + 1} / $_totalPages · NCERT / CBSE',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFA2A8B8),
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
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
                  tooltip: 'Bookmark page',
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    widget.appState.toggleHandwrittenBookmark(pageKey);
                    setState(() {});
                  },
                  icon: Icon(
                    isSaved
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isSaved ? _accent : Colors.white,
                    size: 21,
                  ),
                ),
                IconButton(
                  tooltip: 'Share page',
                  visualDensity: VisualDensity.compact,
                  onPressed: _copyPage,
                  icon: const Icon(Icons.share_outlined, size: 19),
                ),
                IconButton(
                  tooltip: 'Fullscreen',
                  visualDensity: VisualDensity.compact,
                  onPressed: () => setState(() => _fullscreen = true),
                  icon: const Icon(Icons.fullscreen_rounded, size: 22),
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
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    child: _showSearch
                        ? Padding(
                            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                            child: TextField(
                              controller: _searchCtrl,
                              autofocus: true,
                              onChanged: _jumpToSearch,
                              style: const TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                hintText:
                                    'Jump to topic or ${ch.subject.label} term...',
                                hintStyle:
                                    const TextStyle(color: Color(0xFF9CA3AF)),
                                filled: true,
                                fillColor: const Color(0xFF181B23),
                                prefixIcon: const Icon(Icons.search_rounded,
                                    color: Color(0xFF9CA3AF), size: 19),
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
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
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
                    itemBuilder: (_, idx) => _ZoomableNotebookSheet(
                      key: ValueKey('hw_sheet_${ch.id}_$idx'),
                      fullscreen: _fullscreen,
                      pageNumber: idx + 1,
                      totalPages: _totalPages,
                      chapter: ch,
                      topic: idx == 0 ? null : ch.topics[idx - 1],
                    ),
                  ),
                ),
                if (!_fullscreen)
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    color: const Color(0xFF0A0B0E),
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
                                  ? const Color(0xFF14161C)
                                  : const Color(0xFF1E212B),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '← Prev',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: _page == 0
                                    ? const Color(0xFF6B7280)
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          '${_page + 1} / $_totalPages',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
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
                                horizontal: 18, vertical: 9),
                            decoration: BoxDecoration(
                              color: _page + 1 >= _totalPages
                                  ? const Color(0xFF1E212B)
                                  : _accent,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Next →',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: _page + 1 >= _totalPages
                                    ? const Color(0xFF6B7280)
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

class _ZoomableNotebookSheet extends StatefulWidget {
  final bool fullscreen;
  final int pageNumber;
  final int totalPages;
  final BioChapter chapter;
  final BioTopic? topic;

  const _ZoomableNotebookSheet({
    super.key,
    required this.fullscreen,
    required this.pageNumber,
    required this.totalPages,
    required this.chapter,
    required this.topic,
  });

  @override
  State<_ZoomableNotebookSheet> createState() => _ZoomableNotebookSheetState();
}

class _ZoomableNotebookSheetState extends State<_ZoomableNotebookSheet> {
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
    final padH = widget.fullscreen ? 4.0 : 10.0;
    final padV = widget.fullscreen ? 6.0 : 8.0;
    final isChem = widget.chapter.subject == BioSubject.chemistry;
    final headerLabel = isChem
        ? 'CHEMISTRY · NCERT / CBSE'
        : 'BIOLOGY · NCERT / CBSE';
    final headerColor = isChem
        ? const Color(0xFF0C4A6E)
        : const Color(0xFF14532D);

    return Stack(
      children: [
        LayoutBuilder(
          builder: (context, viewport) => GestureDetector(
            onDoubleTap: () {
              if (_ctrl.value.getMaxScaleOnAxis() > 1.05) {
                _ctrl.value = Matrix4.identity();
              } else {
                _ctrl.value = Matrix4.identity()
                  ..scaleByDouble(1.85, 1.85, 1.0, 1.0);
              }
            },
            child: InteractiveViewer(
              transformationController: _ctrl,
              minScale: 1.0,
              maxScale: 3.5,
              // Outer scroll moves the ENTIRE rounded warm-white paper sheet
              // (borders, margin lines, handwriting & diagrams) smoothly together!
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: padH, vertical: padV),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (viewport.maxHeight - padV * 2).clamp(240.0, 2000.0),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: double.infinity,
                      color: _kPaperWarm,
                      child: CustomPaint(
                        painter: _NotebookMarginPainter(),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(34, 14, 18, 32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    headerLabel,
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontStyle: FontStyle.italic,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w800,
                                      color: headerColor,
                                      letterSpacing: 0.4,
                                    ),
                                  ),
                                  Text(
                                    'Page ${widget.pageNumber} / ${widget.totalPages}',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF475569),
                                      fontFeatures: [
                                        FontFeature.tabularFigures()
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 22),
                              if (widget.topic == null)
                                ..._buildSummaryContent(widget.chapter)
                              else
                                ..._buildTopicContent(
                                  widget.chapter.subject,
                                  widget.topic!,
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (_isZoomed)
          Positioned(
            top: 16,
            right: 20,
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

  List<Widget> _buildSummaryContent(BioChapter ch) {
    final schematic = chapterSchematicDiagram(ch.id);
    final isChem = ch.subject == BioSubject.chemistry;

    return [
      _YellowHeading(ch.title),
      const SizedBox(height: 14),
      _RuledHandText(
        ch.subtitle,
        subject: ch.subject,
        fontSize: 16.5,
        color: _kInkBlack,
      ),
      const SizedBox(height: 14),
      _SectionBadge(
        label: '★ Quick Summary',
        bg: isChem ? _kHighlightBlue : _kHighlightGreen,
        fg: isChem ? const Color(0xFF0C4A6E) : const Color(0xFF14532D),
      ),
      const SizedBox(height: 10),
      ...ch.onePageSummary.map(
        (line) => _ArrowBullet(line, subject: ch.subject),
      ),
      if (schematic != null) ...[
        const SizedBox(height: 14),
        schematic,
      ],
    ];
  }

  List<Widget> _buildTopicContent(BioSubject subject, BioTopic t) {
    final isChem = subject == BioSubject.chemistry;
    final schematic = t.number == 1
        ? chapterSchematicDiagram(t.chapterId)
        : null;

    return [
      _YellowHeading(t.title),
      const SizedBox(height: 14),
      _RuledHandText(
        t.intro,
        subject: subject,
        fontSize: 16.5,
        color: _kInkBlack,
      ),
      const SizedBox(height: 14),
      _SectionBadge(
        label: '★ Key Points',
        bg: isChem ? _kHighlightBlue : _kHighlightPeach,
        fg: isChem ? const Color(0xFF0C4A6E) : const Color(0xFF14532D),
      ),
      const SizedBox(height: 10),
      ...t.quickNotes.map(
        (line) => _ArrowBullet(line, subject: subject),
      ),
      if (t.coreConcept.trim().isNotEmpty) ...[
        const SizedBox(height: 12),
        _PaperBox(
          title: 'Core Concept',
          bg: _kFormulaBoxBg,
          border: const Color(0xFF1E3A8A),
          lines: [t.coreConcept],
        ),
      ],
      if (t.definitions.isNotEmpty) ...[
        const SizedBox(height: 12),
        _PaperBox(
          title: 'Important Definitions',
          bg: _kFormulaBoxBg,
          border: const Color(0xFF1E3A8A),
          lines: t.definitions.map((d) => '• ${d.term}: ${d.meaning}').toList(),
        ),
      ],
      if (schematic != null) ...[
        const SizedBox(height: 14),
        schematic,
      ] else if (t.diagram != null) ...[
        const SizedBox(height: 14),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFCBD5E1)),
          ),
          padding: const EdgeInsets.all(6),
          child: BioDiagramCard(
            type: t.diagram!,
            caption: t.diagramCaption,
          ),
        ),
      ],
      if (t.examPoints.isNotEmpty) ...[
        const SizedBox(height: 12),
        _HighlightNoteBox(
          bg: _kHighlightPink.withValues(alpha: 0.72),
          fg: const Color(0xFF831843),
          prefix: '★ Exam Tip: ',
          items: t.examPoints,
        ),
      ],
      if (t.commonMistakes.isNotEmpty) ...[
        const SizedBox(height: 12),
        _HighlightNoteBox(
          bg: _kHighlightYellow.withValues(alpha: 0.78),
          fg: const Color(0xFF713F12),
          prefix: 'Remember: ',
          items: t.commonMistakes,
        ),
      ],
    ];
  }
}

class _NotebookMarginPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final marginPaint = Paint()
      ..color = _kMarginCoral.withValues(alpha: 0.65)
      ..strokeWidth = 0.9;
    canvas.drawLine(const Offset(24, 0), Offset(24, size.height), marginPaint);

    final headerPaint = Paint()
      ..color = _kMarginCoral.withValues(alpha: 0.6)
      ..strokeWidth = 1.0;
    canvas.drawLine(const Offset(0, 42), Offset(size.width, 42), headerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _YellowHeading extends StatelessWidget {
  final String text;
  const _YellowHeading(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _kHighlightYellow,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: _kHandFont,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 1.28,
          color: _kInkBlack,
          decoration: TextDecoration.underline,
          decorationColor: _kInkBlack,
          decorationThickness: 1.6,
        ),
      ),
    );
  }
}

class _SectionBadge extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  const _SectionBadge({
    required this.label,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'serif',
          fontSize: 13.5,
          fontWeight: FontWeight.w800,
          color: fg,
        ),
      ),
    );
  }
}

class _ArrowBullet extends StatelessWidget {
  final String text;
  final BioSubject subject;
  const _ArrowBullet(this.text, {required this.subject});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 1),
            child: Text(
              '→ ',
              style: TextStyle(
                color: Color(0xFFDC2626),
                fontSize: 16,
                fontWeight: FontWeight.w800,
                height: 1.82,
              ),
            ),
          ),
          Expanded(
            child: _RuledHandText(
              text,
              subject: subject,
              fontSize: 15.5,
              color: _kInkCharcoal,
            ),
          ),
        ],
      ),
    );
  }
}

class _RuledHandText extends StatelessWidget {
  final String text;
  final BioSubject subject;
  final double fontSize;
  final Color color;

  const _RuledHandText(
    this.text, {
    required this.subject,
    this.fontSize = 15.5,
    this.color = _kInkCharcoal,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = TextStyle(
      fontFamily: _kHandFont,
      fontSize: fontSize,
      height: 1.82,
      fontWeight: FontWeight.w400,
      color: color,
    );
    final span = SubjectTermHighlighter.annotate(
      text,
      subject: subject,
      baseStyle: baseStyle,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.of(context).size.width - 72;
        return CustomPaint(
          painter: _BaselineRulePainter(
            span: span,
            maxWidth: width,
            textScaler: MediaQuery.textScalerOf(context),
          ),
          child: Text.rich(span),
        );
      },
    );
  }
}

class _BaselineRulePainter extends CustomPainter {
  final TextSpan span;
  final double maxWidth;
  final TextScaler textScaler;

  _BaselineRulePainter({
    required this.span,
    required this.maxWidth,
    required this.textScaler,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final tp = TextPainter(
      text: span,
      textDirection: TextDirection.ltr,
      textScaler: textScaler,
    )..layout(maxWidth: size.width > 0 ? size.width : maxWidth);

    final paint = Paint()
      ..color = _kRuledLine
      ..strokeWidth = 1.05;

    for (final metric in tp.computeLineMetrics()) {
      final y = metric.baseline + 4.0;
      if (y <= size.height + 2) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BaselineRulePainter oldDelegate) {
    return oldDelegate.span != span ||
        oldDelegate.maxWidth != maxWidth ||
        oldDelegate.textScaler != textScaler;
  }
}

class _PaperBox extends StatelessWidget {
  final String title;
  final Color bg;
  final Color border;
  final List<String> lines;

  const _PaperBox({
    required this.title,
    required this.bg,
    required this.border,
    required this.lines,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border, width: 1.3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: border,
            ),
          ),
          const SizedBox(height: 6),
          ...lines.map(
            (l) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                l,
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 13.5,
                  height: 1.48,
                  color: _kInkBlack,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HighlightNoteBox extends StatelessWidget {
  final Color bg;
  final Color fg;
  final String prefix;
  final List<String> items;

  const _HighlightNoteBox({
    required this.bg,
    required this.fg,
    required this.prefix,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '$prefix$item',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w600,
                    fontSize: 13.5,
                    height: 1.45,
                    color: fg,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
