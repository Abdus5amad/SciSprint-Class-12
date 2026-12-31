import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_selector.dart';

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
            child: const Row(
              children: [
                Icon(Icons.offline_pin_rounded,
                    color: BioColors.primary, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Bright warm-white digital notebook sheets stored offline. Double-tap or pinch to zoom, and tap fullscreen for distraction-free reading.',
                    style: TextStyle(fontSize: 12.2),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...chapters.map((ch) {
            final bookmarked =
                widget.appState.handwrittenBookmarks.contains(ch.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(13),
                  leading: Container(
                    width: 50,
                    height: 62,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFCF4),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: _subject.color, width: 1.6),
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
                  subtitle: Text(
                    '${ch.topics.length + 1} bright notebook pages · Offline',
                    style: const TextStyle(fontSize: 12),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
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

class _NotebookReaderScreen extends StatefulWidget {
  final BioChapter chapter;
  final AppState appState;

  const _NotebookReaderScreen({
    required this.chapter,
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
      _zoomCtrl.value = Matrix4.identity()..scaleByDouble(1.85, 1.85, 1, 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ch = widget.chapter;
    final totalPages = ch.topics.length + 1;
    final bookmarked = widget.appState.handwrittenBookmarks.contains(ch.id);

    return Scaffold(
      backgroundColor: BioColors.bgDark,
      appBar: _fullscreen
          ? null
          : AppBar(
              title: Text('Notebook · Ch ${ch.ncertNumber}',
                  style: const TextStyle(fontSize: 16)),
              actions: [
                IconButton(
                  tooltip: 'Fullscreen',
                  onPressed: () => setState(() => _fullscreen = true),
                  icon: const Icon(Icons.fullscreen_rounded),
                ),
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
                    color: bookmarked ? ch.subject.color : null,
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
                    itemCount: totalPages,
                    itemBuilder: (_, idx) {
                      final isSummary = idx == 0;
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
                                color: const Color(0xFFFFFCF4), // Bright warm white paper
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
                                  padding: const EdgeInsets.fromLTRB(48, 22, 16, 26),
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          '${ch.subject.label.toUpperCase()} · CH ${ch.ncertNumber}',
                                          style: const TextStyle(
                                            color: Color(0xFFB91C1C),
                                            fontSize: 11,
                                            fontWeight: FontWeight.w900,
                                            letterSpacing: 0.8,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          'Page ${idx + 1}/$totalPages',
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
                                      ..._buildTopicPage(ch.topics[idx - 1]),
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
                        Text('Page ${_page + 1} / $totalPages',
                            style: const TextStyle(fontWeight: FontWeight.w800)),
                        const Spacer(),
                        FilledButton(
                          onPressed: _page + 1 >= totalPages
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
    return [
      Text(
        ch.title,
        style: const TextStyle(
          color: Color(0xFF1E3A8A),
          fontSize: 23,
          fontWeight: FontWeight.w900,
          height: 1.2,
        ),
      ),
      const SizedBox(height: 14),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFFEF08A),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Text(
          '★ HIGH-YIELD REVISION SHEET',
          style: TextStyle(
            color: Color(0xFF111827),
            fontWeight: FontWeight.w900,
            fontSize: 12.5,
          ),
        ),
      ),
      const SizedBox(height: 14),
      ...ch.onePageSummary.map((line) => Padding(
            padding: const EdgeInsets.only(bottom: 13),
            child: Text(
              '→ $line',
              style: const TextStyle(
                color: Color(0xFF0F172A),
                fontSize: 15.5,
                height: 1.58,
                fontWeight: FontWeight.w600,
              ),
            ),
          )),
    ];
  }

  List<Widget> _buildTopicPage(BioTopic t) {
    return [
      Text(
        'Topic ${t.number}: ${t.title}',
        style: const TextStyle(
          color: Color(0xFF1E3A8A),
          fontSize: 20.5,
          fontWeight: FontWeight.w900,
          height: 1.22,
        ),
      ),
      const SizedBox(height: 12),
      ...t.quickNotes.map((line) => Padding(
            padding: const EdgeInsets.only(bottom: 11),
            child: Text(
              '• $line',
              style: const TextStyle(
                color: Color(0xFF111827),
                fontSize: 15,
                height: 1.58,
                fontWeight: FontWeight.w500,
              ),
            ),
          )),
      const SizedBox(height: 10),
      if (t.definitions.isNotEmpty) ...[
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFBBF7D0),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('★ KEY DEFINITIONS',
                  style: TextStyle(
                      color: Color(0xFF14532D),
                      fontWeight: FontWeight.w900,
                      fontSize: 12)),
              const SizedBox(height: 6),
              ...t.definitions.map((d) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Text(
                      '${d.term}: ${d.meaning}',
                      style: const TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 14,
                          height: 1.48,
                          fontWeight: FontWeight.w600),
                    ),
                  )),
            ],
          ),
        ),
      ],
    ];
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
