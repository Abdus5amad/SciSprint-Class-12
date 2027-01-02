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

/// Phase 2 **PYQ & Board Practice** screen (600 unique offline Class 12 PCB
/// questions: 200 Biology + 200 Chemistry + 200 Physics).
///
/// Features:
/// - Unified `Biology | Chemistry | Physics` selector (green / cyan / purple)
/// - Live persisted subject dashboard (`BANK | TRIED | CORRECT | ACCURACY`)
/// - Chapter-wise navigation across all 37 applicable NCERT Class 12 chapters
/// - Single search bar & single filter strip (`All / Easy / Medium / Hard / Saved`)
/// - Paginated `ListView.builder` (25 cards per page) for smooth 60/120Hz scrolling
/// - Practice Mode (instant feedback + explanations) & timed Board Exam Mode
/// - Direct shortcut to `OmrHubScreen`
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

  late BioSubject _subject;
  List<PyqBoardItem> _items = const [];
  bool _loading = true;
  String? _loadError;

  // Navigation: null = chapter hub, '__all__' = all 200 Qs, else chapterId
  String? _selectedChapterId;

  // Single filter state
  String _query = '';
  String _difficulty = 'All';
  bool _savedOnly = false;
  int _visibleLimit = _pageSize;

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
    widget.appState?.removeListener(_onStateChanged);
    _scrollCtrl.removeListener(_onScroll);
    _searchCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

  void _onScroll() {
    if (_selectedChapterId == null || !_scrollCtrl.hasClients) return;
    final pos = _scrollCtrl.position;
    if (pos.pixels >= pos.maxScrollExtent - 380) {
      final total = _filteredItems().length;
      if (_visibleLimit < total) {
        setState(() {
          _visibleLimit = (_visibleLimit + _pageSize).clamp(0, total);
        });
      }
    }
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
      });
      if (_scrollCtrl.hasClients) _scrollCtrl.jumpTo(0);
    } catch (e) {
      if (!mounted || subject != _subject) return;
      setState(() {
        _loading = false;
        _loadError = 'Could not load ${subject.label} question bank.';
      });
    }
  }

  void _onSubjectChanged(BioSubject next) {
    if (next == _subject) return;
    setState(() {
      _subject = next;
      _selectedChapterId = null;
      _query = '';
      _difficulty = 'All';
      _savedOnly = false;
      _visibleLimit = _pageSize;
      _searchCtrl.clear();
    });
    _load(next);
  }

  void _openChapter(String chapterKey) {
    setState(() {
      _selectedChapterId = chapterKey;
      _query = '';
      _difficulty = 'All';
      _savedOnly = false;
      _visibleLimit = _pageSize;
      _searchCtrl.clear();
    });
    if (_scrollCtrl.hasClients) _scrollCtrl.jumpTo(0);
  }

  void _backToChapters() {
    setState(() {
      _selectedChapterId = null;
      _query = '';
      _difficulty = 'All';
      _savedOnly = false;
      _searchCtrl.clear();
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
    } else {
      setState(() {
        if (!_localBookmarks.add(qid)) _localBookmarks.remove(qid);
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
    final targetIds = _selectedChapterId == null || _selectedChapterId == '__all__'
        ? _items.map((e) => e.id).toList()
        : _items
            .where((e) => e.chapterId == _selectedChapterId)
            .map((e) => e.id)
            .toList();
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

  List<PyqBoardItem> _scopeItems() {
    final chap = _selectedChapterId;
    if (chap == null || chap == '__all__') return _items;
    return _items.where((it) => it.chapterId == chap).toList(growable: false);
  }

  List<PyqBoardItem> _filteredItems() {
    final scope = _scopeItems();
    final q = _query.trim().toLowerCase();
    return scope.where((it) {
      if (_difficulty != 'All' && it.difficulty != _difficulty) return false;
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
    final examQs = pool.length > 25 ? pool.take(25).toList() : List<PyqBoardItem>.from(pool);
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

    // Live subject-wide stats from persisted state
    final subjAttempted =
        _items.where((it) => _pickedFor(it.id) != null).length;
    final subjCorrect = _items
        .where((it) => _pickedFor(it.id) == it.correctIndex)
        .length;
    final accPct =
        subjAttempted == 0 ? 0 : ((subjCorrect / subjAttempted) * 100).round();
    final savedCount = _items.where((it) => _isBookmarked(it.id)).length;

    final inChapterHub = _selectedChapterId == null;
    final filtered = inChapterHub ? const <PyqBoardItem>[] : _filteredItems();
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

  Widget _buildChapterHub(
    BuildContext context,
    Color accent,
    bool isDark,
    int savedCount,
  ) {
    final chapters = chaptersForSubject(_subject);

    return ListView.builder(
      controller: _scrollCtrl,
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 28),
      itemCount: chapters.length + 1,
      itemBuilder: (ctx, idx) {
        if (idx == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quick Action Row: Board Exam + All 200 + OMR
              Row(
                children: [
                  Expanded(
                    child: TactileScale(
                      onTap: () => _launchBoardExam(
                        pool: _items,
                        title: '${_subject.label} Board Exam',
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: accent.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.timer_outlined, color: accent, size: 20),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Board Exam',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    'Timed · No reveal',
                                    style: TextStyle(
                                      fontSize: 10,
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
                  const SizedBox(width: 8),
                  Expanded(
                    child: TactileScale(
                      onTap: () => _openChapter('__all__'),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isDark
                              ? BioColors.surfaceDark
                              : BioColors.surfaceLight,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isDark
                                ? BioColors.borderDark
                                : BioColors.borderLight,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.list_alt_rounded,
                                color: accent, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'All ${_items.length} Qs',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    '$savedCount bookmarked',
                                    style: const TextStyle(
                                      fontSize: 10,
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
                      builder: (_) => OmrHubScreen(appState: widget.appState!),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 13, vertical: 10),
                    decoration: BoxDecoration(
                      color: isDark
                          ? BioColors.surfaceDark
                          : BioColors.surfaceLight,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isDark
                            ? BioColors.borderDark
                            : BioColors.borderLight,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.grid_on_rounded, color: accent, size: 18),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'OMR Bubble Sheet Practice',
                            style: TextStyle(
                              fontSize: 12.5,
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
                    'CHAPTERS (${chapters.length})',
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
              const SizedBox(height: 8),
            ],
          );
        }

        final ch = chapters[idx - 1];
        final chItems = _items
            .where((it) => it.chapterId == ch.id)
            .toList(growable: false);
        final total = chItems.length;
        final attempted =
            chItems.where((it) => _pickedFor(it.id) != null).length;
        final correct =
            chItems.where((it) => _pickedFor(it.id) == it.correctIndex).length;
        final pct = total == 0 ? 0 : ((attempted / total) * 100).round();

        return RepaintBoundary(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: TactileScale(
              onTap: () => _openChapter(ch.id),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color:
                      isDark ? BioColors.surfaceDark : BioColors.surfaceLight,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: attempted > 0
                        ? accent.withValues(alpha: 0.45)
                        : (isDark
                            ? BioColors.borderDark
                            : BioColors.borderLight),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text(
                            'CH ${ch.ncertNumber.toString().padLeft(2, '0')}',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w900,
                              color: accent,
                              fontFeatures: const [
                                FontFeature.tabularFigures()
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            ch.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13.8,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(Icons.chevron_right_rounded, size: 19),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          '$total Qs  ·  $attempted Tried  ·  $correct Correct',
                          style: const TextStyle(
                            fontSize: 11.2,
                            fontWeight: FontWeight.w600,
                            color: BioColors.textSecondaryDark,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '$pct%',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w900,
                            color: accent,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: total == 0 ? 0 : attempted / total,
                        minHeight: 5,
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
          ),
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
                    label: const Text('Chapters', style: TextStyle(fontSize: 11)),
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
                      style:
                          TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // SINGLE search bar
              TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() {
                  _query = v;
                  _visibleLimit = _pageSize;
                }),
                decoration: InputDecoration(
                  hintText:
                      'Search ${_subject.label} questions, topics, chapters...',
                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded, size: 18),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() {
                              _query = '';
                              _visibleLimit = _pageSize;
                            });
                          },
                        )
                      : null,
                  isDense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                ),
              ),
              const SizedBox(height: 8),
              // SINGLE filter strip
              SizedBox(
                height: 36,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final d in ['All', 'Easy', 'Medium', 'Hard'])
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ChoiceChip(
                          label: Text(d, style: const TextStyle(fontSize: 11.5)),
                          selected: _difficulty == d,
                          showCheckmark: false,
                          visualDensity: VisualDensity.compact,
                          onSelected: (_) => setState(() {
                            _difficulty = d;
                            _visibleLimit = _pageSize;
                          }),
                        ),
                      ),
                    FilterChip(
                      avatar: Icon(
                        _savedOnly
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        size: 15,
                        color: _savedOnly ? accent : null,
                      ),
                      label: Text(
                        'Saved ($savedCount)',
                        style: const TextStyle(fontSize: 11.5),
                      ),
                      selected: _savedOnly,
                      showCheckmark: false,
                      visualDensity: VisualDensity.compact,
                      onSelected: (v) => setState(() {
                        _savedOnly = v;
                        _visibleLimit = _pageSize;
                      }),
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
                      fontSize: 11.2,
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
                    _savedOnly
                        ? 'No bookmarked questions in this view.'
                        : 'No matching questions found.',
                    style: const TextStyle(
                      fontSize: 14,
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
                                final target = (_scrollCtrl.offset + 340)
                                    .clamp(0.0,
                                        _scrollCtrl.position.maxScrollExtent);
                                _scrollCtrl.animateTo(
                                  target,
                                  duration: const Duration(milliseconds: 240),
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
