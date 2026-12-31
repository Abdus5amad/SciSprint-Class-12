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
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.appState.markTopicOpened(widget.topic.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.topic;
    final chapter = findChapterById(t.chapterId);
    final isDone = widget.appState.completedTopicIds.contains(t.id);
    final isSaved = widget.appState.bookmarkedTopicIds.contains(t.id);

    final allTopics = allBiologyTopics;
    final idx = allTopics.indexWhere((x) => x.id == t.id);
    final nextTopic =
        (idx >= 0 && idx + 1 < allTopics.length) ? allTopics[idx + 1] : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          chapter != null ? 'Ch ${chapter.ncertNumber} · ${chapter.title}' : 'Quick Notes',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        actions: [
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
              color: isSaved ? BioColors.primary : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
        children: [
          // Topic Header
          Row(
            children: [
              Chip(
                label: Text('Topic ${t.number} · ${t.estimatedMinutes} min'),
                visualDensity: VisualDensity.compact,
              ),
              const SizedBox(width: 8),
              if (t.diagram != null)
                const Chip(
                  avatar: Icon(Icons.image_outlined,
                      size: 14, color: BioColors.primaryDark),
                  label: Text('Diagram'),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            t.title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 24,
                ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                t.intro,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 15,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Concise Line-by-Line Notes
          _SectionHeading(Icons.format_list_bulleted_rounded, 'Quick Notes'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: t.quickNotes
                    .map((line) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 6),
                                width: 7,
                                height: 7,
                                decoration: const BoxDecoration(
                                  color: BioColors.primary,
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
                                      ?.copyWith(fontSize: 14.5),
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

          // Scientific Diagram (if present)
          if (t.diagram != null) ...[
            _SectionHeading(Icons.biotech_rounded, 'Labelled Diagram'),
            BioDiagramCard(type: t.diagram!, caption: t.diagramCaption),
            const SizedBox(height: 18),
          ],

          // Core Concept Explanation
          _SectionHeading(Icons.lightbulb_outline_rounded, 'Understand the Concept'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                t.coreConcept,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.5,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Important Definitions
          if (t.definitions.isNotEmpty) ...[
            _SectionHeading(Icons.menu_book_rounded, 'Important Definitions'),
            ...t.definitions.map((d) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: RichText(
                        text: TextSpan(
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontSize: 14,
                              ),
                          children: [
                            TextSpan(
                              text: '${d.term}: ',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                color: BioColors.primary,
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

          // Key Terminology
          if (t.terminology.isNotEmpty) ...[
            _SectionHeading(Icons.label_outline_rounded, 'Key Terminology'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: t.terminology
                  .map((term) => Chip(label: Text(term)))
                  .toList(),
            ),
            const SizedBox(height: 18),
          ],

          // Daily Life Examples
          if (t.dailyLifeExamples.isNotEmpty) ...[
            _SectionHeading(Icons.nature_people_rounded, 'Daily Life Examples'),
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
                                const Icon(Icons.auto_awesome_rounded,
                                    size: 16, color: BioColors.accentTeal),
                                const SizedBox(width: 8),
                                Expanded(child: Text(ex)),
                              ],
                            ),
                          ))
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 18),
          ],

          // Exam Points & Common Mistakes
          _SectionHeading(Icons.star_rounded, 'Exam-Focused Key Points'),
          _CalloutCard(
            color: BioColors.primary,
            icon: Icons.verified_rounded,
            items: t.examPoints,
          ),
          const SizedBox(height: 14),
          _SectionHeading(Icons.warning_amber_rounded, 'Common Student Mistakes'),
          _CalloutCard(
            color: BioColors.accentAmber,
            icon: Icons.error_outline_rounded,
            items: t.commonMistakes,
          ),
          const SizedBox(height: 22),

          // Topic-wise Questions (Mandatory 4–5 per topic)
          _SectionHeading(
            Icons.quiz_rounded,
            'Practice Questions (${t.questions.length})',
          ),
          TopicQuizWidget(
            questions: t.questions,
            appState: widget.appState,
          ),
          const SizedBox(height: 14),

          // Mark Complete & Next Topic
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
                    backgroundColor:
                        isDone ? BioColors.primaryDark : BioColors.primary,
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

  const _SectionHeading(this.icon, this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: BioColors.primary),
          const SizedBox(width: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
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

  const _CalloutCard({
    required this.color,
    required this.icon,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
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
                              ?.copyWith(fontSize: 13.8),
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
