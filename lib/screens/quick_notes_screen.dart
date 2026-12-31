import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'topic_detail_screen.dart';

class QuickNotesScreen extends StatefulWidget {
  final AppState appState;

  const QuickNotesScreen({super.key, required this.appState});

  @override
  State<QuickNotesScreen> createState() => _QuickNotesScreenState();
}

class _QuickNotesScreenState extends State<QuickNotesScreen> {
  String _query = '';
  String? _expandedChapterId = 'ch05';

  IconData _chapterIcon(String name) => switch (name) {
        'favorite' => Icons.favorite_rounded,
        'psychology' => Icons.psychology_rounded,
        'spa' => Icons.spa_rounded,
        'biotech' => Icons.biotech_rounded,
        'eco' => Icons.eco_rounded,
        _ => Icons.menu_book_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final filteredTopics = q.isEmpty
        ? <BioTopic>[]
        : allBiologyTopics
            .where((t) =>
                t.title.toLowerCase().contains(q) ||
                t.intro.toLowerCase().contains(q) ||
                t.terminology.any((term) => term.toLowerCase().contains(q)))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Notes'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              label: const Text('Class 10 NCERT'),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search topics, terms (e.g., nephron, auxin)...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () => setState(() => _query = ''),
                    )
                  : null,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
          const SizedBox(height: 12),
          if (q.isNotEmpty) ...[
            Text(
              '${filteredTopics.length} matching topic${filteredTopics.length == 1 ? '' : 's'}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            if (filteredTopics.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(
                    child: Text('No topics matched your search.'),
                  ),
                ),
              )
            else
              ...filteredTopics.map((t) => _buildTopicTile(context, t)),
          ] else ...[
            ...allBiologyChapters.map((ch) => _buildChapterCard(context, ch)),
          ],
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              'Follows the rationalised NCERT Class 10 Science Biology chapters: Ch 5, 6, 7, 8 & 13.',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChapterCard(BuildContext context, BioChapter ch) {
    final isExpanded = _expandedChapterId == ch.id;
    final doneCount = ch.topics
        .where((t) => widget.appState.completedTopicIds.contains(t.id))
        .length;
    final color = Color(ch.accentColorValue);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _expandedChapterId = isExpanded ? null : ch.id;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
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
                          Text(
                            'Chapter ${ch.ncertNumber} · ${ch.title}',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            ch.subtitle,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontSize: 12.5),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: LinearProgressIndicator(
                                    value: ch.topics.isEmpty
                                        ? 0
                                        : doneCount / ch.topics.length,
                                    minHeight: 5,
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
                                  fontWeight: FontWeight.w700,
                                  color: color,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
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
              ...ch.topics.map((t) => _buildTopicRow(context, t, color)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTopicRow(BuildContext context, BioTopic t, Color color) {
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
        backgroundColor: done
            ? BioColors.primary
            : color.withValues(alpha: 0.14),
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
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
      subtitle: Text(
        '${t.estimatedMinutes} min · ${t.questions.length} Qs${t.diagram != null ? ' · Diagram' : ''}',
        style: const TextStyle(fontSize: 12),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (saved)
            const Icon(Icons.bookmark_rounded,
                size: 18, color: BioColors.primary),
          const Icon(Icons.chevron_right_rounded, size: 20),
        ],
      ),
    );
  }

  Widget _buildTopicTile(BuildContext context, BioTopic t) {
    final ch = findChapterById(t.chapterId);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        child: _buildTopicRow(
          context,
          t,
          ch != null ? Color(ch.accentColorValue) : BioColors.primary,
        ),
      ),
    );
  }
}
