import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_selector.dart';
import 'topic_detail_screen.dart';

class QuickNotesScreen extends StatefulWidget {
  final AppState appState;

  const QuickNotesScreen({super.key, required this.appState});

  @override
  State<QuickNotesScreen> createState() => _QuickNotesScreenState();
}

class _QuickNotesScreenState extends State<QuickNotesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _expandedChapterId;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  IconData _chapterIcon(String name) => switch (name) {
        'favorite' => Icons.favorite_rounded,
        'psychology' => Icons.psychology_rounded,
        'spa' => Icons.spa_rounded,
        'biotech' => Icons.biotech_rounded,
        'eco' => Icons.eco_rounded,
        'science' => Icons.science_rounded,
        'bolt' => Icons.bolt_rounded,
        'visibility' => Icons.visibility_rounded,
        _ => Icons.menu_book_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final activeSubject = widget.appState.activeSubject;
    final chapters = chaptersForSubject(activeSubject);
    final q = _query.trim().toLowerCase();

    final searchResults = q.isEmpty
        ? <BioTopic>[]
        : allBiologyTopics
            .where((t) =>
                t.title.toLowerCase().contains(q) ||
                t.intro.toLowerCase().contains(q) ||
                t.terminology.any((term) => term.toLowerCase().contains(q)) ||
                t.definitions
                    .any((d) => d.term.toLowerCase().contains(q)))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Notes'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Chip(
              label: Text(
                '${allPcbChapters.length} Chapters',
                style: const TextStyle(fontSize: 11.5),
              ),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          SubjectSelectorBar(
            selected: activeSubject,
            onChanged: (s) {
              widget.appState.setActiveSubject(s);
              setState(() => _expandedChapterId = null);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _searchController,
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search any PCB topic, term, or definition...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
          const SizedBox(height: 14),
          if (q.isNotEmpty) ...[
            Text(
              '${searchResults.length} result${searchResults.length == 1 ? '' : 's'} across Biology, Chemistry & Physics',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            if (searchResults.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(
                    child: Text('No matching topics found. Try another keyword.'),
                  ),
                ),
              )
            else
              ...searchResults.map((t) {
                final ch = findChapterById(t.chapterId);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: _buildTopicRow(
                      context,
                      t,
                      t.subject.color,
                      subtitlePrefix: '${t.subject.shortLabel} · ${ch?.title ?? ''} · ',
                    ),
                  ),
                );
              }),
          ] else ...[
            ...chapters.map((ch) => _buildChapterCard(context, ch)),
          ],
        ],
      ),
    );
  }

  Widget _buildChapterCard(BuildContext context, BioChapter ch) {
    final isExpanded = _expandedChapterId == ch.id ||
        (_expandedChapterId == null && ch == chaptersForSubject(widget.appState.activeSubject).first);
    final doneCount = ch.topics
        .where((t) => widget.appState.completedTopicIds.contains(t.id))
        .length;
    final progress = ch.topics.isEmpty ? 0.0 : doneCount / ch.topics.length;
    final color = ch.subject.color;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _expandedChapterId = isExpanded ? '__none__' : ch.id;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(_chapterIcon(ch.iconName),
                          color: color, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 2),
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  ch.unitLabel,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: color,
                                  ),
                                ),
                              ),
                              if (ch.isFoundation)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: BioColors.warning
                                        .withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    'Saved Foundation',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: BioColors.warning,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Ch ${ch.ncertNumber} · ${ch.title}',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontSize: 15.5),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            ch.subtitle,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontSize: 12.5),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: LinearProgressIndicator(
                                    value: progress,
                                    minHeight: 5.5,
                                    backgroundColor:
                                        color.withValues(alpha: 0.14),
                                    valueColor:
                                        AlwaysStoppedAnimation<Color>(color),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                '$doneCount/${ch.topics.length}',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w800,
                                  color: color,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      isExpanded
                          ? Icons.expand_less_rounded
                          : Icons.expand_more_rounded,
                    ),
                  ],
                ),
              ),
            ),
            if (isExpanded) ...[
              const Divider(height: 1),
              if (ch.onePageSummary.isNotEmpty)
                ListTile(
                  dense: true,
                  leading: Icon(Icons.summarize_rounded, color: color, size: 20),
                  title: Text(
                    'Quick Revision Summary',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                      color: color,
                    ),
                  ),
                  subtitle: Text(
                    '${ch.onePageSummary.length} key takeaways',
                    style: const TextStyle(fontSize: 11.5),
                  ),
                  trailing: Icon(Icons.open_in_new_rounded, color: color, size: 18),
                  onTap: () => _showChapterSummary(context, ch, color),
                ),
              ...ch.topics.map((t) => _buildTopicRow(context, t, color)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTopicRow(
    BuildContext context,
    BioTopic t,
    Color color, {
    String subtitlePrefix = '',
  }) {
    final done = widget.appState.completedTopicIds.contains(t.id);
    final saved = widget.appState.bookmarkedTopicIds.contains(t.id);
    return ListTile(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) =>
                TopicDetailScreen(topic: t, appState: widget.appState),
          ),
        );
      },
      leading: CircleAvatar(
        radius: 15,
        backgroundColor: done ? color : color.withValues(alpha: 0.14),
        child: done
            ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
            : Text(
                '${t.number}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
      ),
      title: Text(
        t.title,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
      ),
      subtitle: Text(
        '$subtitlePrefix${t.estimatedMinutes} min · ${t.questions.length} Qs${t.diagram != null ? ' · Diagram' : ''}',
        style: const TextStyle(fontSize: 11.8),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (saved)
            Icon(Icons.bookmark_rounded, size: 18, color: color),
          const Icon(Icons.chevron_right_rounded, size: 20),
        ],
      ),
    );
  }

  void _showChapterSummary(BuildContext context, BioChapter ch, Color color) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.58,
        minChildSize: 0.4,
        maxChildSize: 0.88,
        builder: (_, scroll) => ListView(
          controller: scroll,
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Icon(Icons.summarize_rounded, color: color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Ch ${ch.ncertNumber} · Quick Revision Summary',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(color: color),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ...ch.onePageSummary.map((line) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 7),
                        width: 7,
                        height: 7,
                        decoration:
                            BoxDecoration(color: color, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          line,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
