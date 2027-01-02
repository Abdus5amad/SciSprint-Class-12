import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/pyq_board_repository.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/pyq_question_card.dart';
import '../widgets/subject_selector.dart';
import '../widgets/tactile_components.dart';
import 'omr_exam_screen.dart';
import 'pyq_exam_screen.dart';

/// Phase 2 **PYQ & Board Practice** screen (1,500 unique offline Class 12 PCB
/// questions: 500 Biology + 500 Chemistry + 500 Physics).
///
/// Features:
/// - Unified `Biology | Chemistry | Physics` selector (green / cyan / purple)
/// - Live persisted subject dashboard (`500 BANK | TRIED | CORRECT | ACCURACY`)
/// - Chapter-wise hub across all 37 applicable NCERT Class 12 chapters with
///   live attempted, correct, accuracy %, and progress bar
/// - Topic-wise filtering inside every chapter using verified Phase 1 topics
/// - Single debounced search bar (questions, topics, chapters), difficulty
///   filter (`All / Easy / Medium / Hard / Saved`), and source filter
///   (`All Sources / Verified PYQ / NCERT Practice / Board Practice`)
/// - O(1) chapter indexing + memoized filter cache + 25-item pagination for
///   smooth 60/120Hz scrolling
/// - Practice Mode, timed Board Exam Mode, and direct `OmrHubScreen` access
class PyqBankScreen extends StatefulWidget {
  final BioSubject initialSubject;
  final AppState? appState;

  const PyqBankScreen({
    super.key,
    this.initialSubject = BioSubject.biology,
    this.appState,
  });

  @override
  State<PyqBankScreen> createState() => _PyqBankScreenState();
}

class _PyqBankScreenState extends State<PyqBankScreen> {
  static const int _pageSize = 25;

  final TextEditingController _searchCtrl = TextEditingController();
  final ScrollController _scrollCtrl = ScrollController();
  Timer? _searchDebounce;

  late BioSubject _subject;
  List<PyqBoardItem> _items = const [];
  bool _loading = true;
  String? _loadError;

  // Navigation: null = chapter hub, '__all__' = all 500 Qs, else chapterId
  String? _selectedChapterId;

  // Single filter state
  String _query = '';
  String _difficulty = 'All';
  String _sourceFilter = 'All'; // All | EXACT_PYQ | NCERT_PRACTICE | BOARD_PRACTICE
  String _topicFilter = 'All'; // All | specific topic name
  bool _savedOnly = false;
  int _visibleLimit = _pageSize;

  // Memoized filter results to avoid re-scanning 500 items on unrelated rebuilds
  List<PyqBoardItem> _cachedFiltered = const [];
  List<String> _cachedTopics = const [];
  Map<String, int> _cachedTopicCounts = const {};
  bool _filterDirty = true;

  // Explanation toggle state (session UI) & fallback local state if appState==null
  final Set<String> _revealed = {};
  final Map<String, int> _localAttempts = {};
  final Set<String> _localBookmarks = {};

  @override
  void initState() {
    super.initState();
    _subject = widget.initialSubject;
    _scrollCtrl.addListener(_onScroll);
    widget.appState?.addListener(_onStateChanged);
    _load(_subject);
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    widget.appState?.removeListener(_onStateChanged);
    _scrollCtrl.removeListener(_onScroll);
    _searchCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onStateChanged() {
    if (!mounted) return;
    if (_savedOnly) _filterDirty = true;
    setState(() {});
  }

  void _onScroll() {
    if (_selectedChapterId == null || !_scrollCtrl.hasClients) return;
    final pos = _scrollCtrl.position;
    if (pos.pixels >= pos.maxScrollExtent - 380) {
      final total = _cachedFiltered.length;
      if (_visibleLimit < total) {
        setState(() {
          _visibleLimit = (_visibleLimit + _pageSize).clamp(0, total);
        });
      }
    }
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 160), () {
      if (!mounted) return;
      setState(() {
        _query = value;
        _visibleLimit = _pageSize;
        _filterDirty = true;
      });
    });
  }

  Future<void> _load(BioSubject subject) async {
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final loaded = await PyqBoardRepository.instance.loadForSubject(subject);
      if (!mounted || subject != _subject) return;
      setState(() {
        _items = loaded;
        _loading = false;
        _filterDirty = true;
      });
      if (_scrollCtrl.hasClients) _scrollCtrl.jumpTo(0);
    } catch (e) {
      if (!mounted || subject != _subject) return;
      setState(() {
        _items = const [];
        _loading = false;
        _loadError = 'Could not load ${subject.label} question bank.\n$e';
      });
    }
  }

  void _resetFilters({String? nextChapter}) {
    _searchDebounce?.cancel();
    _selectedChapterId = nextChapter;
    _query = '';
    _difficulty = 'All';
    _sourceFilter = 'All';
    _topicFilter = 'All';
    _savedOnly = false;
    _visibleLimit = _pageSize;
    _filterDirty = true;
    _searchCtrl.clear();
  }

  void _onSubjectChanged(BioSubject next) {
    if (next == _subject) return;
    setState(() {
      _subject = next;
      _items = const [];
      _resetFilters(nextChapter: null);
    });
    _load(next);
  }

  void _openChapter(String chapterKey) {
    setState(() {
      _resetFilters(nextChapter: chapterKey);
    });
    if (_scrollCtrl.hasClients) _scrollCtrl.jumpTo(0);
  }

  void _backToChapters() {
    setState(() {
      _resetFilters(nextChapter: null);
    });
    if (_scrollCtrl.hasClients) _scrollCtrl.jumpTo(0);
  }

  int? _pickedFor(String qid) {
    final s = widget.appState;
    return s != null ? s.pyqAttempts[qid] : _localAttempts[qid];
  }

  bool _isBookmarked(String qid) {
    final s = widget.appState;
    return s != null
        ? s.savedQuestionIds.contains(qid)
        : _localBookmarks.contains(qid);
  }

  void _toggleBookmark(String qid) {
    final s = widget.appState;
    if (s != null) {
      s.toggleQuestionBookmark(qid);
      if (_savedOnly) _filterDirty = true;
    } else {
      setState(() {
        if (!_localBookmarks.add(qid)) _localBookmarks.remove(qid);
        if (_savedOnly) _filterDirty = true;
      });
    }
  }

  void _selectOption(PyqBoardItem item, int optionIndex) {
    final isCorrect = optionIndex == item.correctIndex;
    final s = widget.appState;
    if (s != null) {
      s.recordPyqAnswer(
        questionId: item.id,
        selectedIndex: optionIndex,
        isCorrect: isCorrect,
      );
      _revealed.add(item.id);
    } else {
      setState(() {
        _localAttempts[item.id] = optionIndex;
        _revealed.add(item.id);
      });
    }
  }

  void _resetCurrentScope() {
    final targetItems = _selectedChapterId == null || _selectedChapterId == '__all__'
        ? _items
        : PyqBoardRepository.instance
            .getChapterItems(_subject, _selectedChapterId!);
    final targetIds = targetItems.map((e) => e.id).toList(growable: false);
    final s = widget.appState;
    if (s != null) {
      s.resetPyqForIds(targetIds);
    } else {
      for (final id in targetIds) {
        _localAttempts.remove(id);
      }
    }
    setState(() {
      for (final id in targetIds) {
        _revealed.remove(id);
      }
    });
  }

  void _recomputeCacheIfNeeded() {
    if (!_filterDirty) return;
    _filterDirty = false;

    final chap = _selectedChapterId;
    if (chap == null) {
      _cachedFiltered = const [];
      _cachedTopics = const [];
      _cachedTopicCounts = const {};
      return;
    }

    final scope = chap == '__all__'
        ? _items
        : PyqBoardRepository.instance.getChapterItems(_subject, chap);

    if (chap != '__all__') {
      final counts = <String, int>{};
      for (final it in scope) {
        if (it.topic.isNotEmpty) {
          counts[it.topic] = (counts[it.topic] ?? 0) + 1;
        }
      }
      _cachedTopics = PyqBoardRepository.instance.getTopicsForChapter(_subject, chap);
      _cachedTopicCounts = counts;
    } else {
      _cachedTopics = const [];
      _cachedTopicCounts = const {};
    }

    final q = _query.trim().toLowerCase();
    _cachedFiltered = scope.where((it) {
      if (_topicFilter != 'All' && it.topic != _topicFilter) return false;
      if (_difficulty != 'All' && it.difficulty != _difficulty) return false;
      if (_sourceFilter != 'All' && it.sourceType != _sourceFilter) return false;
      if (_savedOnly && !_isBookmarked(it.id)) return false;
      if (q.isNotEmpty) {
        return it.question.toLowerCase().contains(q) ||
            it.topic.toLowerCase().contains(q) ||
            it.chapterLabel.toLowerCase().contains(q);
      }
      return true;
    }).toList(growable: false);
  }

  void _launchBoardExam({required List<PyqBoardItem> pool, required String title}) {
    if (pool.isEmpty) return;
    final examQs = pool.length > 25
        ? pool.take(25).toList(growable: false)
        : List<PyqBoardItem>.from(pool);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PyqExamScreen(
          subject: _subject,
          title: title,
          questions: examQs,
          appState: widget.appState,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = _subject.color;

    _recomputeCacheIfNeeded();

    // Live subject-wide stats from persisted state
    final subjAttempted =
        _items.where((it) => _pickedFor(it.id) != null).length;
    final subjCorrect =
        _items.where((it) => _pickedFor(it.id) == it.correctIndex).length;
    final accPct =
        subjAttempted == 0 ? 0 : ((subjCorrect / subjAttempted) * 100).round();
    final savedCount = _items.where((it) => _isBookmarked(it.id)).length;

    final inChapterHub = _selectedChapterId == null;
    final filtered = _cachedFiltered;
    final shownCount =
        filtered.length < _visibleLimit ? filtered.length : _visibleLimit;

    return Scaffold(
      appBar: AppBar(
        title: const Text('PYQ & Board Practice'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (!inChapterHub) {
              _backToChapters();
            } else {
              Navigator.of(context).maybePop();
            }
          },
        ),
        actions: [
          if (subjAttempted > 0)
            TextButton.icon(
              onPressed: _resetCurrentScope,
              icon: const Icon(Icons.refresh_rounded, size: 17),
              label: const Text('Reset'),
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
            child: Column(
              children: [
                SubjectSelectorBar(
                  selected: _subject,
                  onChanged: _onSubjectChanged,
                ),
                const SizedBox(height: 10),
                // Live Subject Dashboard Banner
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        accent.withValues(alpha: isDark ? 0.22 : 0.14),
                        isDark ? BioColors.surfaceDark : BioColors.surfaceLight,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: accent.withValues(alpha: 0.35)),
                  ),
                  child: Row(
                    children: [
                      _StatPill(
                        label: 'BANK',
                        value: '${_items.length}',
                        color: accent,
                      ),
                      _divider(),
                      _StatPill(
                        label: 'TRIED',
                        value: '$subjAttempted',
                        color:
                            isDark ? Colors.white : BioColors.textPrimaryLight,
                      ),
                      _divider(),
                      _StatPill(
                        label: 'CORRECT',
                        value: '$subjCorrect',
                        color: BioColors.primary,
                      ),
                      _divider(),
                      _StatPill(
                        label: 'ACCURACY',
                        value: '$accPct%',
                        color: BioColors.warning,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: _loading
                ? Center(child: CircularProgressIndicator(color: accent))
                : _loadError != null
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _loadError!,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 10),
                            FilledButton(
                              onPressed: () => _load(_subject),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : inChapterHub
                        ? _buildChapterHub(context, accent, isDark, savedCount)
                        : _buildQuestionList(
                            context,
                            accent,
                            isDark,
                            savedCount,
                            filtered,
                            shownCount,
                          ),
          ),
        ],
      ),
    );
  }

  IconData _chapterIconFor(BioSubject s, int ncertNum) {
    return switch (s) {
      BioSubject.biology => switch (ncertNum) {
          1 => Icons.local_florist_rounded,
          2 => Icons.favorite_outline_rounded,
          3 => Icons.health_and_safety_outlined,
          4 => Icons.account_tree_outlined,
          5 => Icons.biotech_rounded,
          6 => Icons.timeline_rounded,
          7 => Icons.shield_outlined,
          8 => Icons.bubble_chart_outlined,
          9 => Icons.science_outlined,
          10 => Icons.vaccines_outlined,
          11 => Icons.groups_outlined,
          12 => Icons.eco_outlined,
          _ => Icons.public_rounded,
        },
      BioSubject.chemistry => switch (ncertNum) {
          1 => Icons.water_drop_outlined,
          2 => Icons.battery_charging_full_rounded,
          3 => Icons.speed_rounded,
          4 => Icons.hexagon_outlined,
          5 => Icons.hub_outlined,
          6 => Icons.blur_circular_rounded,
          7 => Icons.local_bar_outlined,
          8 => Icons.science_rounded,
          9 => Icons.grain_rounded,
          _ => Icons.medication_outlined,
        },
      BioSubject.physics => switch (ncertNum) {
          1 => Icons.electric_bolt_rounded,
          2 => Icons.bolt_outlined,
          3 => Icons.power_outlined,
          4 => Icons.compass_calibration_outlined,
          5 => Icons.explore_outlined,
          6 => Icons.loop_rounded,
          7 => Icons.graphic_eq_rounded,
          8 => Icons.wifi_tethering_rounded,
          9 => Icons.visibility_outlined,
          10 => Icons.waves_rounded,
          11 => Icons.wb_sunny_outlined,
          12 => Icons.scatter_plot_outlined,
          13 => Icons.radio_button_checked_rounded,
          _ => Icons.memory_rounded,
        },
    };
  }

  Widget _buildChapterHub(
    BuildContext context,
    Color accent,
    bool isDark,
    int savedCount,
  ) {
    final chapters = chaptersForSubject(_subject);

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth >= 330 ? 2 : 1;
        final cardExtent = crossAxisCount == 2 ? 166.0 : 138.0;

        return CustomScrollView(
          controller: _scrollCtrl,
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Compact Quick Action Row: Board Exam + All 500 Qs
                    Row(
                      children: [
                        Expanded(
                          child: TactileScale(
                            onTap: () => _launchBoardExam(
                              pool: _items,
                              title: '${_subject.label} Board Exam',
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 11),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    accent.withValues(alpha: isDark ? 0.22 : 0.14),
                                    accent.withValues(alpha: isDark ? 0.08 : 0.05),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: accent.withValues(alpha: 0.35),
                                  width: 0.9,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: accent.withValues(alpha: 0.18),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Icon(Icons.timer_outlined,
                                        color: accent, size: 17),
                                  ),
                                  const SizedBox(width: 9),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Board Exam',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12.2,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        Text(
                                          'Timed · No reveal',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 9.8,
                                            color: BioColors.textSecondaryDark,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: TactileScale(
                            onTap: () => _openChapter('__all__'),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 11),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? BioColors.surfaceDark
                                    : BioColors.surfaceLight,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isDark
                                      ? BioColors.borderDark
                                      : BioColors.borderLight,
                                  width: 0.9,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: accent.withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Icon(Icons.list_alt_rounded,
                                        color: accent, size: 17),
                                  ),
                                  const SizedBox(width: 9),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'All ${_items.length} Qs',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 12.2,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        Text(
                                          '$savedCount bookmarked',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 9.8,
                                            color: BioColors.textSecondaryDark,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (widget.appState != null) ...[
                      const SizedBox(height: 8),
                      TactileScale(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                OmrHubScreen(appState: widget.appState!),
                          ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 13, vertical: 10),
                          decoration: BoxDecoration(
                            color: isDark
                                ? BioColors.surfaceDark
                                : BioColors.surfaceLight,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: isDark
                                  ? BioColors.borderDark
                                  : BioColors.borderLight,
                              width: 0.9,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.grid_on_rounded,
                                  color: accent, size: 18),
                              const SizedBox(width: 10),
                              const Expanded(
                                child: Text(
                                  'OMR Bubble Sheet Practice',
                                  style: TextStyle(
                                    fontSize: 12.4,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const Icon(Icons.chevron_right_rounded, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Text(
                          '${_subject.label.toUpperCase()} CHAPTERS (${chapters.length})',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.7,
                            color: BioColors.textSecondaryDark,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'NCERT Class 12 · Offline',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: accent,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 28),
              sliver: SliverGrid.builder(
                itemCount: chapters.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  mainAxisExtent: cardExtent,
                ),
                itemBuilder: (ctx, idx) {
                  final ch = chapters[idx];
                  // O(1) chapter index lookup
                  final chItems = PyqBoardRepository.instance
                      .getChapterItems(_subject, ch.id);
                  final total = chItems.length;
                  int attempted = 0;
                  int correct = 0;
                  for (final it in chItems) {
                    final pick = _pickedFor(it.id);
                    if (pick != null) {
                      attempted++;
                      if (pick == it.correctIndex) correct++;
                    }
                  }
                  final completionPct =
                      total == 0 ? 0 : ((attempted / total) * 100).round();

                  return RepaintBoundary(
                    child: TactileScale(
                      onTap: () => _openChapter(ch.id),
                      child: Container(
                        padding: const EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              accent.withValues(
                                alpha: isDark
                                    ? (attempted > 0 ? 0.14 : 0.06)
                                    : (attempted > 0 ? 0.10 : 0.04),
                              ),
                              isDark
                                  ? BioColors.surfaceDark
                                  : BioColors.surfaceLight,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: attempted > 0
                                ? accent.withValues(alpha: 0.45)
                                : (isDark
                                    ? BioColors.borderDark
                                        .withValues(alpha: 0.7)
                                    : BioColors.borderLight),
                            width: attempted > 0 ? 1.1 : 0.8,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black
                                  .withValues(alpha: isDark ? 0.28 : 0.06),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Top row: CH badge + subject-specific icon
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: accent.withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                  child: Text(
                                    'CH ${ch.ncertNumber.toString().padLeft(2, '0')}',
                                    style: TextStyle(
                                      fontSize: 9.8,
                                      fontWeight: FontWeight.w900,
                                      color: accent,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: accent.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  child: Icon(
                                    _chapterIconFor(_subject, ch.ncertNumber),
                                    size: 16,
                                    color: accent,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 9),
                            // Full readable chapter title
                            Expanded(
                              child: Text(
                                ch.title,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12.6,
                                  height: 1.24,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            // Question count + tried / correct
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '$total Qs · $attempted/$total · ✓$correct',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: BioColors.textSecondaryDark,
                                      fontFeatures: [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '$completionPct%',
                                  style: TextStyle(
                                    fontSize: 10.6,
                                    fontWeight: FontWeight.w900,
                                    color: attempted > 0
                                        ? accent
                                        : BioColors.textSecondaryDark,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(99),
                              child: LinearProgressIndicator(
                                value: total == 0 ? 0 : attempted / total,
                                minHeight: 4.5,
                                backgroundColor: isDark
                                    ? BioColors.surfaceElevatedDark
                                    : const Color(0xFFE5E7EB),
                                color: accent,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildQuestionList(
    BuildContext context,
    Color accent,
    bool isDark,
    int savedCount,
    List<PyqBoardItem> filtered,
    int shownCount,
  ) {
    final chap = _selectedChapterId == '__all__'
        ? null
        : findChapterById(_selectedChapterId!);
    final scopeTitle = chap != null
        ? 'Ch ${chap.ncertNumber.toString().padLeft(2, '0')} · ${chap.title}'
        : 'All ${_subject.label} Questions';

    final sourceOptions = const <(String, String)>[
      ('All', 'All Sources'),
      ('EXACT_PYQ', 'Verified PYQ'),
      ('NCERT_PRACTICE', 'NCERT Practice'),
      ('BOARD_PRACTICE', 'Board Practice'),
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              // Chapter breadcrumb + Board Exam launcher
              Row(
                children: [
                  ActionChip(
                    avatar: const Icon(Icons.apps_rounded, size: 15),
                    label:
                        const Text('Chapters', style: TextStyle(fontSize: 11)),
                    visualDensity: VisualDensity.compact,
                    onPressed: _backToChapters,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      scopeTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.2,
                        fontWeight: FontWeight.w800,
                        color: accent,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      foregroundColor: accent,
                    ),
                    onPressed: filtered.isEmpty
                        ? null
                        : () => _launchBoardExam(
                              pool: filtered,
                              title: scopeTitle,
                            ),
                    icon: const Icon(Icons.timer_outlined, size: 16),
                    label: const Text(
                      'Exam',
                      style: TextStyle(
                          fontSize: 11.5, fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // SINGLE debounced search bar
              TextField(
                controller: _searchCtrl,
                onChanged: _onSearchChanged,
                decoration: InputDecoration(
                  hintText:
                      'Search ${_subject.label} questions, topics, chapters...',
                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                  suffixIcon: _searchCtrl.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded, size: 18),
                          onPressed: () {
                            _searchDebounce?.cancel();
                            _searchCtrl.clear();
                            setState(() {
                              _query = '';
                              _visibleLimit = _pageSize;
                              _filterDirty = true;
                            });
                          },
                        )
                      : null,
                  isDense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                ),
              ),
              // TOPIC-WISE FILTER CHIPS (shown when inside a chapter)
              if (_cachedTopics.length > 1) ...[
                const SizedBox(height: 8),
                SizedBox(
                  height: 34,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ChoiceChip(
                          label: const Text(
                            'All Topics',
                            style: TextStyle(fontSize: 11),
                          ),
                          selected: _topicFilter == 'All',
                          showCheckmark: false,
                          visualDensity: VisualDensity.compact,
                          onSelected: (_) => setState(() {
                            _topicFilter = 'All';
                            _visibleLimit = _pageSize;
                            _filterDirty = true;
                          }),
                        ),
                      ),
                      for (final t in _cachedTopics)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(
                              '$t (${_cachedTopicCounts[t] ?? 0})',
                              style: const TextStyle(fontSize: 11),
                            ),
                            selected: _topicFilter == t,
                            showCheckmark: false,
                            visualDensity: VisualDensity.compact,
                            onSelected: (_) => setState(() {
                              _topicFilter = t;
                              _visibleLimit = _pageSize;
                              _filterDirty = true;
                            }),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 6),
              // SINGLE difficulty + saved filter strip
              SizedBox(
                height: 34,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final d in ['All', 'Easy', 'Medium', 'Hard'])
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ChoiceChip(
                          label: Text(d, style: const TextStyle(fontSize: 11)),
                          selected: _difficulty == d,
                          showCheckmark: false,
                          visualDensity: VisualDensity.compact,
                          onSelected: (_) => setState(() {
                            _difficulty = d;
                            _visibleLimit = _pageSize;
                            _filterDirty = true;
                          }),
                        ),
                      ),
                    FilterChip(
                      avatar: Icon(
                        _savedOnly
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        size: 14,
                        color: _savedOnly ? accent : null,
                      ),
                      label: Text(
                        'Saved ($savedCount)',
                        style: const TextStyle(fontSize: 11),
                      ),
                      selected: _savedOnly,
                      showCheckmark: false,
                      visualDensity: VisualDensity.compact,
                      onSelected: (v) => setState(() {
                        _savedOnly = v;
                        _visibleLimit = _pageSize;
                        _filterDirty = true;
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              // SINGLE source category filter strip
              SizedBox(
                height: 32,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final entry in sourceOptions)
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ChoiceChip(
                          label: Text(
                            entry.$2,
                            style: const TextStyle(fontSize: 10.5),
                          ),
                          selected: _sourceFilter == entry.$1,
                          showCheckmark: false,
                          visualDensity: VisualDensity.compact,
                          onSelected: (_) => setState(() {
                            _sourceFilter = entry.$1;
                            _visibleLimit = _pageSize;
                            _filterDirty = true;
                          }),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    'Showing $shownCount of ${filtered.length} questions',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: isDark
                          ? BioColors.textSecondaryDark
                          : BioColors.textSecondaryLight,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Practice Mode',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: BioColors.textSecondaryDark,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Text(
                    _sourceFilter == 'EXACT_PYQ'
                        ? 'No verified CBSE PDF papers imported yet.\nSwitch to NCERT Practice or Board Practice.'
                        : (_savedOnly
                            ? 'No bookmarked questions in this view.'
                            : 'No matching questions found.'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              : ListView.builder(
                  controller: _scrollCtrl,
                  padding: const EdgeInsets.fromLTRB(14, 4, 14, 28),
                  itemCount:
                      shownCount + (shownCount < filtered.length ? 1 : 0),
                  itemBuilder: (context, idx) {
                    if (idx >= shownCount) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: OutlinedButton(
                            onPressed: () => setState(() {
                              _visibleLimit = (_visibleLimit + _pageSize)
                                  .clamp(0, filtered.length);
                            }),
                            child: Text(
                              'Load more (${filtered.length - shownCount} left)',
                            ),
                          ),
                        ),
                      );
                    }
                    final item = filtered[idx];
                    final picked = _pickedFor(item.id);
                    final isRevealed =
                        _revealed.contains(item.id) || picked != null;

                    return PyqQuestionCard(
                      key: ValueKey(item.id),
                      item: item,
                      displayNumber: idx + 1,
                      accent: accent,
                      selectedOption: picked,
                      showExplanation: isRevealed,
                      examMode: false,
                      isBookmarked: _isBookmarked(item.id),
                      onSelectOption: (oi) => _selectOption(item, oi),
                      onToggleBookmark: () => _toggleBookmark(item.id),
                      onToggleExplanation: () {
                        setState(() {
                          if (!_revealed.add(item.id)) {
                            _revealed.remove(item.id);
                          }
                        });
                      },
                      onNextQuestion: idx < shownCount - 1
                          ? () {
                              if (_scrollCtrl.hasClients) {
                                final target = (_scrollCtrl.offset + 340).clamp(
                                  0.0,
                                  _scrollCtrl.position.maxScrollExtent,
                                );
                                _scrollCtrl.animateTo(
                                  target,
                                  duration: const Duration(milliseconds: 220),
                                  curve: Curves.easeOutCubic,
                                );
                              }
                            }
                          : null,
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _divider() => Container(
        height: 26,
        width: 1,
        color: BioColors.borderDark,
      );
}

class _StatPill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatPill({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: color,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
              color: BioColors.textSecondaryDark,
            ),
          ),
        ],
      ),
    );
  }
}
