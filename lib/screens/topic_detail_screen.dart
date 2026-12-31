import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/bio_diagram.dart';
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
                ('Compact', 0.9),
                ('Normal', 1.0),
                ('Large', 1.15),
                ('XL', 1.3),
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
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              Chip(
                backgroundColor: accent.withValues(alpha: 0.14),
                labelStyle: TextStyle(color: accent, fontWeight: FontWeight.w700),
                label: Text('${t.subject.label} · Topic ${t.number}'),
                visualDensity: VisualDensity.compact,
              ),
              Chip(
                label: Text('${t.estimatedMinutes} min read'),
                visualDensity: VisualDensity.compact,
              ),
              if (t.diagram != null)
                const Chip(
                  avatar: Icon(Icons.biotech_rounded, size: 14),
                  label: Text('Diagram'),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            t.title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 23 * ts,
                ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                t.intro,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 15 * ts,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 18),

          if (t.learningObjectives.isNotEmpty) ...[
            _SectionHeading(Icons.flag_rounded, 'Learning Objectives', accent),
            _CalloutCard(
              color: accent,
              icon: Icons.check_circle_outline_rounded,
              items: t.learningObjectives,
              textScale: ts,
            ),
            const SizedBox(height: 18),
          ],

          _SectionHeading(Icons.format_list_bulleted_rounded, 'Detailed Quick Notes', accent),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: t.quickNotes
                    .map((line) => Padding(
                          padding: const EdgeInsets.only(bottom: 11),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 7),
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  color: accent,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  line,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(fontSize: 14.5 * ts),
                                ),
                              ),
                            ],
                          ),
                        ))
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 18),

          if (t.diagram != null) ...[
            _SectionHeading(Icons.biotech_rounded, 'Labelled Diagram', accent),
            BioDiagramCard(type: t.diagram!, caption: t.diagramCaption),
            const SizedBox(height: 18),
          ],

          if (t.table != null) ...[
            _SectionHeading(Icons.table_chart_rounded, t.table!.title, accent),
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
                      color: accent.withValues(alpha: 0.14),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(t.table!.leftHeader,
                            style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: accent,
                                fontSize: 13 * ts)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(t.table!.rightHeader,
                            style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: accent,
                                fontSize: 13 * ts)),
                      ),
                    ],
                  ),
                  ...t.table!.rows.map((r) => TableRow(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(r.left,
                                style: TextStyle(fontSize: 12.8 * ts)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(r.right,
                                style: TextStyle(fontSize: 12.8 * ts)),
                          ),
                        ],
                      )),
                ],
              ),
            ),
            const SizedBox(height: 18),
          ],

          _SectionHeading(Icons.lightbulb_outline_rounded, 'Scientific Explanation', accent),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                t.coreConcept,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.5 * ts,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 18),

          if (t.definitions.isNotEmpty) ...[
            _SectionHeading(Icons.menu_book_rounded, 'Important Definitions', accent),
            ...t.definitions.map((d) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: RichText(
                        text: TextSpan(
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontSize: 14 * ts,
                              ),
                          children: [
                            TextSpan(
                              text: '${d.term}: ',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: accent,
                              ),
                            ),
                            TextSpan(text: d.meaning),
                          ],
                        ),
                      ),
                    ),
                  ),
                )),
            const SizedBox(height: 14),
          ],

          if (t.terminology.isNotEmpty) ...[
            _SectionHeading(Icons.label_outline_rounded, 'Key Terminology', accent),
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
            _SectionHeading(Icons.nature_people_rounded, 'Real-World Examples', accent),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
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
                                      style: TextStyle(fontSize: 13.8 * ts)),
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

          _SectionHeading(Icons.star_rounded, 'Exam-Focused Key Points', accent),
          _CalloutCard(
            color: BioColors.success,
            icon: Icons.verified_rounded,
            items: t.examPoints,
            textScale: ts,
          ),
          const SizedBox(height: 14),
          _SectionHeading(Icons.warning_amber_rounded, 'Common Student Mistakes', BioColors.warning),
          _CalloutCard(
            color: BioColors.warning,
            icon: Icons.error_outline_rounded,
            items: t.commonMistakes,
            textScale: ts,
          ),
          const SizedBox(height: 22),

          _SectionHeading(
            Icons.quiz_rounded,
            'Practice Questions (${t.questions.length})',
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
                    foregroundColor: Colors.white,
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

class _SectionHeading extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _SectionHeading(this.icon, this.title, this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalloutCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final List<String> items;
  final double textScale;

  const _CalloutCard({
    required this.color,
    required this.icon,
    required this.items,
    required this.textScale,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Column(
        children: items
            .map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(icon, size: 17, color: color),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(fontSize: 13.8 * textScale),
                        ),
                      ),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }
}
