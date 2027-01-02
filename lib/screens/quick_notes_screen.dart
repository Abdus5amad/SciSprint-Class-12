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

/// Unified **Quick Notes** screen matching the dual-button chapter card layout
/// (`Normal Notes` + `Handwritten Notes`) consistently across **Biology,
/// Chemistry, and Physics** — zero subject mixing.
class QuickNotesScreen extends StatefulWidget {
  final AppState appState;

  const QuickNotesScreen({super.key, required this.appState});

  @override
  State<QuickNotesScreen> createState() => _QuickNotesScreenState();
}

class _QuickNotesScreenState extends State<QuickNotesScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String _query = '';
  String? _expandedChapterId;

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeSubject = widget.appState.activeSubject;
    final chapters = chaptersForSubject(activeSubject);
    final subjectTopics = topicsForSubject(activeSubject);
    final q = _query.trim().toLowerCase();

    // Filter strictly within the selected subject (never mix PCB content!)
    final searchResults = q.isEmpty
        ? <BioTopic>[]
        : subjectTopics
            .where((t) =>
                t.title.toLowerCase().contains(q) ||
                t.intro.toLowerCase().contains(q) ||
                t.terminology.any((term) => term.toLowerCase().contains(q)) ||
                t.definitions.any((d) => d.term.toLowerCase().contains(q)))
            .toList(growable: false);

    return Scaffold(
      backgroundColor: isDark ? Colors.black : BioColors.bgLight,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header matching reference screenshot
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Notes',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                      color: isDark ? Colors.white : BioColors.textPrimaryLight,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Class 12 ${activeSubject.label} · CBSE (NCERT) · ${chapters.length} Chapters · ${subjectTopics.length} Topics',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark
                          ? const Color(0xFF9CA3AF)
                          : BioColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SubjectSelectorBar(
                    selected: activeSubject,
                    onChanged: (s) {
                      widget.appState.setActiveSubject(s);
                      setState(() {
                        _expandedChapterId = null;
                        _query = '';
                        _searchController.clear();
                      });
                      if (_scrollController.hasClients) {
                        _scrollController.jumpTo(0);
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _searchController,
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText:
                          'Search ${activeSubject.label} chapters, topics, terms...',
                      prefixIcon: const Icon(Icons.search_rounded, size: 20),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear_rounded, size: 18),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                            )
                          : null,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 11),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                key: ValueKey('qn_list_${activeSubject.code}'),
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                children: [
                  if (q.isNotEmpty) ...[
                    Text(
                      '${searchResults.length} result${searchResults.length == 1 ? '' : 's'} in ${activeSubject.label}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 10),
                    if (searchResults.isEmpty)
                      const Card(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(
                            child: Text(
                              'No matching topics found. Try another keyword.',
                            ),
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
                              activeSubject.color,
                              subtitlePrefix: '${ch?.title ?? ''} · ',
                            ),
                          ),
                        );
                      }),
                  ] else ...[
                    ...chapters.map((ch) => _buildChapterCard(context, ch)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChapterCard(BuildContext context, BioChapter ch) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isExpanded = _expandedChapterId == ch.id;
    final doneCount = ch.topics
        .where((t) => widget.appState.completedTopicIds.contains(t.id))
        .length;
    final totalMin =
        ch.topics.fold<int>(0, (sum, t) => sum + t.estimatedMinutes);
    final pageCount = buildChapterNotebookPages(ch).length;
    final color = ch.subject.color;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF171A22) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? const Color(0xFF252936) : BioColors.borderLight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top badge row: "Chapter 01 · Unit" + "0/X done"
            Row(
              children: [
                Flexible(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Chapter ${ch.ncertNumber.toString().padLeft(2, '0')} · ${ch.unitLabel}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: color,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '$doneCount/${ch.topics.length} done',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? const Color(0xFF9CA3AF)
                        : BioColors.textSecondaryLight,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              ch.title,
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
                height: 1.22,
                color: isDark ? Colors.white : BioColors.textPrimaryLight,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${ch.topics.length} ${ch.topics.length == 1 ? 'topic' : 'topics'} · ~$totalMin min · ${ch.subtitle}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                height: 1.32,
                color: isDark
                    ? const Color(0xFF9CA3AF)
                    : BioColors.textSecondaryLight,
              ),
            ),
            const SizedBox(height: 14),
            // Dual side-by-side buttons: Normal Notes & Handwritten Notes
            Row(
              children: [
                Expanded(
                  child: TactileScale(
                    onTap: () {
                      setState(() {
                        _expandedChapterId = isExpanded ? null : ch.id;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF0F261A)
                            : const Color(0xFFE8F7EE),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFF22C55E).withValues(alpha: 0.35),
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.menu_book_rounded,
                              color: Color(0xFF34D37B), size: 19),
                          SizedBox(height: 8),
                          Text(
                            'Normal Notes',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(height: 1),
                          Text(
                            'Detailed Chapter Notes',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10.5,
                              color: Color(0xFF9CA3AF),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TactileScale(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => BioHandwrittenReaderScreen(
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
                            ? const Color(0xFF2A2112)
                            : const Color(0xFFFFF6E5),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFFF5C842).withValues(alpha: 0.38),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.edit_note_rounded,
                              color: Color(0xFFF5C842), size: 20),
                          const SizedBox(height: 8),
                          const Text(
                            'Handwritten Notes',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            '$pageCount Study Sheets',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: Color(0xFF9CA3AF),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // Expandable topic list when Normal Notes is tapped
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              child: isExpanded
                  ? Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Column(
                        children: [
                          Divider(
                            color: Theme.of(context).dividerColor,
                            height: 1,
                          ),
                          const SizedBox(height: 6),
                          ...ch.topics.map(
                            (t) => _buildTopicRow(context, t, color),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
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
    final isDone = widget.appState.completedTopicIds.contains(t.id);
    final isSaved = widget.appState.bookmarkedTopicIds.contains(t.id);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      leading: CircleAvatar(
        radius: 15,
        backgroundColor:
            isDone ? BioColors.primary : color.withValues(alpha: 0.14),
        child: isDone
            ? const Icon(Icons.check_rounded, color: Colors.black, size: 16)
            : Text(
                '${t.number}',
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
      ),
      title: Text(
        t.title,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.8),
      ),
      subtitle: Text(
        '$subtitlePrefix${t.estimatedMinutes} min · ${t.questions.length} Qs',
        style: const TextStyle(fontSize: 11.5),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isSaved)
            Icon(Icons.bookmark_rounded, size: 17, color: color),
          const Icon(Icons.chevron_right_rounded, size: 19),
        ],
      ),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => TopicDetailScreen(
              topic: t,
              appState: widget.appState,
            ),
          ),
        );
      },
    );
  }
}
