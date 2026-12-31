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
        padding: const EdgeInsets.all(16),
        children: [
          SubjectSelectorBar(
            selected: _subject,
            onChanged: (s) => setState(() => _subject = s),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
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
                    'Digital ruled-paper revision sheets stored offline — pinch to zoom, bookmark, and swipe pages. (Custom scanned PDF import can be added when real scans are provided.)',
                    style: TextStyle(fontSize: 12.2),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...chapters.map((ch) {
            final bookmarked =
                widget.appState.handwrittenBookmarks.contains(ch.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  leading: Container(
                    width: 48,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF6E8),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: _subject.color, width: 1.5),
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
                    '${ch.topics.length + 1} notebook pages · Offline ready',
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
  int _page = 0;

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ch = widget.chapter;
    final totalPages = ch.topics.length + 1;
    final bookmarked = widget.appState.handwrittenBookmarks.contains(ch.id);

    return Scaffold(
      appBar: AppBar(
        title: Text('Notebook · Ch ${ch.ncertNumber}',
            style: const TextStyle(fontSize: 16)),
        actions: [
          IconButton(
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
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pc,
              onPageChanged: (i) => setState(() => _page = i),
              itemCount: totalPages,
              itemBuilder: (_, idx) {
                final isSummary = idx == 0;
                return Padding(
                  padding: const EdgeInsets.all(14),
                  child: InteractiveViewer(
                    minScale: 0.9,
                    maxScale: 3.5,
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFCF8EC),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.45),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: CustomPaint(
                        painter: _NotebookPaperPainter(),
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(52, 26, 20, 26),
                          children: isSummary
                              ? _buildSummaryPage(ch)
                              : _buildTopicPage(ch.topics[idx - 1]),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Row(
                children: [
                  OutlinedButton(
                    onPressed: _page == 0
                        ? null
                        : () => _pc.previousPage(
                            duration: const Duration(milliseconds: 240),
                            curve: Curves.easeOut),
                    child: const Text('Prev Page'),
                  ),
                  const Spacer(),
                  Text('Page ${_page + 1} / $totalPages',
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  const Spacer(),
                  FilledButton(
                    onPressed: _page + 1 >= totalPages
                        ? null
                        : () => _pc.nextPage(
                            duration: const Duration(milliseconds: 240),
                            curve: Curves.easeOut),
                    style: FilledButton.styleFrom(
                      backgroundColor: ch.subject.color,
                      foregroundColor: Colors.black,
                    ),
                    child: const Text('Next Page'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSummaryPage(BioChapter ch) {
    return [
      Text(
        ch.unitLabel.toUpperCase(),
        style: const TextStyle(
          color: Color(0xFFB91C1C),
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 1,
        ),
      ),
      const SizedBox(height: 4),
      Text(
        'Chapter ${ch.ncertNumber}: ${ch.title}',
        style: const TextStyle(
          color: Color(0xFF1E3A8A),
          fontSize: 22,
          fontWeight: FontWeight.w900,
        ),
      ),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFFEF08A).withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Text(
          '★ HIGH-YIELD REVISION POINTS',
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontWeight: FontWeight.w900,
            fontSize: 12,
          ),
        ),
      ),
      const SizedBox(height: 14),
      ...ch.onePageSummary.asMap().entries.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              '→ ${e.value}',
              style: const TextStyle(
                color: Color(0xFF1E293B),
                fontSize: 14.5,
                height: 1.55,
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
          fontSize: 19,
          fontWeight: FontWeight.w900,
        ),
      ),
      const SizedBox(height: 10),
      ...t.quickNotes.map((line) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: Text(
              '• $line',
              style: const TextStyle(
                color: Color(0xFF1F2937),
                fontSize: 14,
                height: 1.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          )),
      const SizedBox(height: 10),
      if (t.definitions.isNotEmpty) ...[
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFBBF7D0).withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Key Definitions:',
                  style: TextStyle(
                      color: Color(0xFF14532D),
                      fontWeight: FontWeight.w900,
                      fontSize: 12)),
              const SizedBox(height: 4),
              ...t.definitions.map((d) => Text(
                    '${d.term}: ${d.meaning}',
                    style: const TextStyle(
                        color: Color(0xFF1F2937), fontSize: 13),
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
      ..color = const Color(0xFF93C5FD).withValues(alpha: 0.55)
      ..strokeWidth = 1;
    for (double y = 36; y < size.height; y += 26) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }
    final marginPaint = Paint()
      ..color = const Color(0xFFEF4444).withValues(alpha: 0.55)
      ..strokeWidth = 1.4;
    canvas.drawLine(const Offset(40, 0), Offset(40, size.height), marginPaint);

    final holePaint = Paint()..color = const Color(0xFF17191F);
    for (double y = 60; y < size.height - 40; y += 110) {
      canvas.drawCircle(Offset(18, y), 7, holePaint);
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
        ..color = Colors.red.withValues(alpha: 0.4)
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
