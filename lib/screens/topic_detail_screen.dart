import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/exam_tools_data.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/bio_diagram.dart';
import '../widgets/tactile_components.dart';
import '../widgets/topic_quiz_widget.dart';

class TopicDetailScreen extends StatefulWidget {
  final BioTopic topic;
  final AppState appState;

  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.appState,
  });

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  double _readProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.appState.markTopicOpened(widget.topic.id);
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final max = _scrollController.position.maxScrollExtent;
    final next = max <= 0 ? 1.0 : (_scrollController.offset / max).clamp(0.0, 1.0);
    if ((next - _readProgress).abs() > 0.02) {
      setState(() => _readProgress = next);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _showTextSizeSheet() {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Reading Text Size',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 14),
            Row(
              children: [
                ('90%', 0.9),
                ('100%', 1.0),
                ('115%', 1.15),
                ('130%', 1.3),
              ].map((opt) {
                final selected =
                    (widget.appState.textScale - opt.$2).abs() < 0.05;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(opt.$1),
                      selected: selected,
                      showCheckmark: false,
                      onSelected: (_) {
                        widget.appState.setTextScale(opt.$2);
                        setState(() {});
                        Navigator.of(ctx).pop();
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.topic;
    final chapter = findChapterById(t.chapterId);
    final isDone = widget.appState.completedTopicIds.contains(t.id);
    final isSaved = widget.appState.bookmarkedTopicIds.contains(t.id);
    final accent = t.subject.color;
    final ts = widget.appState.textScale;

    final chPrefix = chapter != null ? 'Ch ${chapter.ncertNumber}' : '';
    final matchingTricks = memoryTricksItems
        .where((m) =>
            m.subject == t.subject &&
            (chPrefix.isEmpty || m.chapter.startsWith(chPrefix)))
        .toList();
    final matchingFormulas = formulaBankItems
        .where((f) =>
            f.subject == t.subject &&
            (chPrefix.isEmpty || f.chapter.startsWith(chPrefix)))
        .toList();

    final allTopics = topicsForSubject(t.subject);
    final idx = allTopics.indexWhere((x) => x.id == t.id);
    final nextTopic =
        (idx >= 0 && idx + 1 < allTopics.length) ? allTopics[idx + 1] : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          chapter != null ? 'Ch ${chapter.ncertNumber} · ${chapter.title}' : t.subject.label,
          style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: LinearProgressIndicator(
            value: _readProgress,
            minHeight: 3,
            backgroundColor: accent.withValues(alpha: 0.14),
            valueColor: AlwaysStoppedAnimation<Color>(accent),
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Adjust text size',
            onPressed: _showTextSizeSheet,
            icon: const Icon(Icons.text_fields_rounded),
          ),
          IconButton(
            tooltip: 'Bookmark topic',
            onPressed: () {
              widget.appState.toggleTopicBookmark(t.id);
              setState(() {});
            },
            icon: Icon(
              isSaved
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: isSaved ? accent : null,
            ),
          ),
        ],
      ),
      body: ListView(
        controller: _scrollController,
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 44),
        children: [
          // Header tags
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _BadgePill('${t.subject.label} · Topic ${t.number}', accent),
              _BadgePill('${t.estimatedMinutes} min read', BioColors.textSecondaryDark),
              if (t.diagram != null) _BadgePill('Diagram', BioColors.chemistry),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            t.title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 24 * ts,
                  height: 1.2,
                ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                t.intro,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 15.5 * ts,
                      height: 1.58,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 18),

          if (t.learningObjectives.isNotEmpty) ...[
            _SectionHeading(Icons.flag_rounded, 'LEARNING OBJECTIVES', accent),
            _HighlightBox(
              badge: 'NCERT TARGET',
              color: accent,
              icon: Icons.check_circle_outline_rounded,
              items: t.learningObjectives,
              textScale: ts,
            ),
            const SizedBox(height: 18),
          ],

          CalloutSectionCard(
            badge: 'NCERT KEY CONCEPT',
            title: 'Quick Revision Notes',
            accent: accent,
            children: List.generate(t.quickNotes.length, (i) {
              final line = t.quickNotes[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 3),
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${i + 1}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: accent,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Text(
                        line,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 15 * ts,
                              height: 1.58,
                            ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: 18),

          if (t.diagram != null) ...[
            _SectionHeading(Icons.biotech_rounded, 'IMPORTANT DIAGRAM', accent),
            BioDiagramCard(type: t.diagram!, caption: t.diagramCaption),
            const SizedBox(height: 18),
          ],

          if (t.table != null) ...[
            _SectionHeading(Icons.table_chart_rounded, t.table!.title.toUpperCase(), accent),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Table(
                border: TableBorder.symmetric(
                  inside: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 0.7,
                  ),
                ),
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.16),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(11),
                        child: Text(t.table!.leftHeader,
                            style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: accent,
                                fontSize: 13.5 * ts)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(11),
                        child: Text(t.table!.rightHeader,
                            style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: accent,
                                fontSize: 13.5 * ts)),
                      ),
                    ],
                  ),
                  ...t.table!.rows.map((r) => TableRow(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(11),
                            child: Text(r.left,
                                style: TextStyle(fontSize: 13.2 * ts, height: 1.45)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(11),
                            child: Text(r.right,
                                style: TextStyle(fontSize: 13.2 * ts, height: 1.45)),
                          ),
                        ],
                      )),
                ],
              ),
            ),
            const SizedBox(height: 18),
          ],

          _SectionHeading(Icons.lightbulb_outline_rounded, 'CONCEPT EXPLANATION', accent),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: BioColors.surfaceDark,
              borderRadius: BorderRadius.circular(18),
              border: Border(
                left: BorderSide(color: accent, width: 4),
              ),
            ),
            child: Text(
              t.coreConcept,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 15 * ts,
                    height: 1.6,
                  ),
            ),
          ),
          const SizedBox(height: 18),

          if (t.definitions.isNotEmpty) ...[
            _SectionHeading(Icons.bookmark_added_rounded, 'IMPORTANT DEFINITIONS', BioColors.primary),
            ...t.definitions.map((d) => Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: BioColors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: BioColors.primary.withValues(alpha: 0.30),
                      ),
                    ),
                    child: RichText(
                      text: TextSpan(
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 14.5 * ts,
                              height: 1.52,
                            ),
                        children: [
                          const TextSpan(
                            text: 'DEFINITION · ',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w900,
                              color: BioColors.primary,
                              letterSpacing: 0.6,
                            ),
                          ),
                          TextSpan(
                            text: '${d.term}: ',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              decoration: TextDecoration.underline,
                              decorationColor: BioColors.error,
                              decorationThickness: 2,
                            ),
                          ),
                          TextSpan(text: d.meaning),
                        ],
                      ),
                    ),
                  ),
                )),
            const SizedBox(height: 14),
          ],

          if (matchingFormulas.isNotEmpty) ...[
            _SectionHeading(Icons.functions_rounded, 'IMPORTANT FORMULAS', BioColors.chemistry),
            ...matchingFormulas.map((f) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: BioColors.chemistry.withValues(alpha: 0.09),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: BioColors.chemistry.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FORMULA · ${f.title}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: BioColors.chemistry,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          f.formula,
                          style: TextStyle(
                            fontSize: 16 * ts,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Units: ${f.units} · ${f.example}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12.2 * ts),
                        ),
                      ],
                    ),
                  ),
                )),
            const SizedBox(height: 14),
          ],

          if (matchingTricks.isNotEmpty) ...[
            _SectionHeading(Icons.psychology_rounded, 'MEMORY TRICKS', BioColors.physics),
            ...matchingTricks.map((m) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: BioColors.physics.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: BioColors.physics.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MNEMONIC · ${m.title}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: BioColors.physics,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          m.mnemonic,
                          style: TextStyle(
                            fontSize: 16 * ts,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(m.explanation,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12.8 * ts)),
                      ],
                    ),
                  ),
                )),
            const SizedBox(height: 14),
          ],

          if (t.terminology.isNotEmpty) ...[
            _SectionHeading(Icons.label_rounded, 'REMEMBER THIS (KEY TERMS)', BioColors.chemistry),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: t.terminology
                  .map((term) => Chip(label: Text(term)))
                  .toList(),
            ),
            const SizedBox(height: 18),
          ],

          if (t.dailyLifeExamples.isNotEmpty) ...[
            _SectionHeading(Icons.auto_awesome_rounded, 'REAL-WORLD EXAMPLES', accent),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: t.dailyLifeExamples
                      .map((ex) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.auto_awesome_rounded,
                                    size: 16, color: accent),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(ex,
                                      style: TextStyle(fontSize: 14.2 * ts, height: 1.5)),
                                ),
                              ],
                            ),
                          ))
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 18),
          ],

          _SectionHeading(Icons.star_rounded, '★ IMPORTANT POINTS & EXAM TIPS', BioColors.warning),
          _HighlightBox(
            badge: '★ EXAM TIP',
            color: BioColors.warning,
            icon: Icons.star_rounded,
            items: t.examPoints,
            textScale: ts,
          ),
          const SizedBox(height: 14),

          _SectionHeading(Icons.warning_amber_rounded, 'COMMON MISTAKES', BioColors.error),
          _HighlightBox(
            badge: 'COMMON MISTAKE',
            color: BioColors.error,
            icon: Icons.error_outline_rounded,
            items: t.commonMistakes,
            textScale: ts,
          ),
          const SizedBox(height: 18),

          if (chapter != null && chapter.onePageSummary.isNotEmpty) ...[
            _SectionHeading(Icons.summarize_rounded, 'CHAPTER SUMMARY', BioColors.primary),
            _HighlightBox(
              badge: 'QUICK REVISION',
              color: BioColors.primary,
              icon: Icons.arrow_right_alt_rounded,
              items: chapter.onePageSummary,
              textScale: ts,
            ),
            const SizedBox(height: 20),
          ],

          _SectionHeading(
            Icons.quiz_rounded,
            'PRACTICE QUESTIONS (${t.questions.length})',
            accent,
          ),
          TopicQuizWidget(questions: t.questions, appState: widget.appState),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    widget.appState.toggleTopicCompleted(t.id);
                    setState(() {});
                  },
                  icon: Icon(
                    isDone
                        ? Icons.check_circle_rounded
                        : Icons.check_circle_outline_rounded,
                  ),
                  label: Text(isDone ? 'Completed' : 'Mark Complete'),
                  style: FilledButton.styleFrom(
                    backgroundColor: isDone ? BioColors.primaryDark : accent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              if (nextTopic != null) ...[
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => TopicDetailScreen(
                          topic: nextTopic,
                          appState: widget.appState,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text('Next'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 14),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _BadgePill extends StatelessWidget {
  final String text;
  final Color color;
  const _BadgePill(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11.2,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _SectionHeading(this.icon, this.title, this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 12.5,
                letterSpacing: 0.6,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HighlightBox extends StatelessWidget {
  final String badge;
  final Color color;
  final IconData icon;
  final List<String> items;
  final double textScale;

  const _HighlightBox({
    required this.badge,
    required this.color,
    required this.icon,
    required this.items,
    required this.textScale,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.20),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              badge,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                color: color,
                letterSpacing: 0.6,
              ),
            ),
          ),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, size: 16, color: color),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 14.3 * textScale,
                              height: 1.52,
                            ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
