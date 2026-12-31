import 'package:material_ui/material_ui.dart';
import '../data/pyq_board_repository.dart';
import '../models/bio_models.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_selector.dart';
import '../widgets/tactile_components.dart';

/// Upgraded **PYQ & Board Practice Bank** (600 unique offline Class 12 PCB
/// questions: 200 Biology + 200 Chemistry + 200 Physics) with interactive
/// A/B/C/D practice, instant feedback, bookmarks, and structured explanation UI.
class PyqBankScreen extends StatefulWidget {
  final BioSubject initialSubject;

  const PyqBankScreen({
    super.key,
    this.initialSubject = BioSubject.biology,
  });

  @override
  State<PyqBankScreen> createState() => _PyqBankScreenState();
}

class _PyqBankScreenState extends State<PyqBankScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final ScrollController _scrollCtrl = ScrollController();

  late BioSubject _subject;
  List<PyqBoardItem> _items = const [];
  bool _loading = true;
  String _query = '';
  String _difficulty = 'All';
  bool _savedOnly = false;

  // Per-session interactive state
  final Map<String, int> _selected = {};
  final Set<String> _revealed = {};
  final Set<String> _bookmarked = {};

  @override
  void initState() {
    super.initState();
    _subject = widget.initialSubject;
    _load(_subject);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  Future<void> _load(BioSubject subject) async {
    setState(() => _loading = true);
    final loaded = await PyqBoardRepository.instance.loadForSubject(subject);
    if (!mounted || subject != _subject) return;
    setState(() {
      _items = loaded;
      _loading = false;
    });
    if (_scrollCtrl.hasClients) {
      _scrollCtrl.jumpTo(0);
    }
  }

  void _onSubjectChanged(BioSubject next) {
    if (next == _subject) return;
    setState(() {
      _subject = next;
      _query = '';
      _difficulty = 'All';
      _savedOnly = false;
      _searchCtrl.clear();
    });
    _load(next);
  }

  Color _diffColor(String d) => switch (d) {
        'Easy' => BioColors.primary,
        'Hard' => BioColors.error,
        _ => BioColors.warning,
      };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = _subject.color;

    final q = _query.trim().toLowerCase();
    final filtered = _items.where((it) {
      if (_difficulty != 'All' && it.difficulty != _difficulty) return false;
      if (_savedOnly && !_bookmarked.contains(it.id)) return false;
      if (q.isNotEmpty) {
        return it.question.toLowerCase().contains(q) ||
            it.chapterLabel.toLowerCase().contains(q) ||
            it.explanation.toLowerCase().contains(q);
      }
      return true;
    }).toList(growable: false);

    // Live subject stats
    final subjAttempted =
        _items.where((it) => _selected.containsKey(it.id)).length;
    final subjCorrect = _items
        .where((it) =>
            _selected.containsKey(it.id) &&
            _selected[it.id] == it.correctIndex)
        .length;
    final accPct =
        subjAttempted == 0 ? 0 : ((subjCorrect / subjAttempted) * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('PYQ & Board Practice'),
        actions: [
          if (subjAttempted > 0)
            TextButton.icon(
              onPressed: () {
                setState(() {
                  for (final it in _items) {
                    _selected.remove(it.id);
                    _revealed.remove(it.id);
                  }
                });
              },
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
                // Live Score & Progress Banner
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        accent.withValues(alpha: isDark ? 0.22 : 0.14),
                        isDark
                            ? BioColors.surfaceDark
                            : BioColors.surfaceLight,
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
                        color: isDark ? Colors.white : BioColors.textPrimaryLight,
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
                const SizedBox(height: 10),
                TextField(
                  controller: _searchCtrl,
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: 'Search ${_subject.label} questions or chapters...',
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                    isDense: true,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 36,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (final d in ['All', 'Easy', 'Medium', 'Hard'])
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(d,
                                style: const TextStyle(fontSize: 11.5)),
                            selected: _difficulty == d,
                            showCheckmark: false,
                            visualDensity: VisualDensity.compact,
                            onSelected: (_) => setState(() => _difficulty = d),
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
                          'Saved (${_bookmarked.length})',
                          style: const TextStyle(fontSize: 11.5),
                        ),
                        selected: _savedOnly,
                        showCheckmark: false,
                        visualDensity: VisualDensity.compact,
                        onSelected: (v) => setState(() => _savedOnly = v),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Text(
                  '${filtered.length} questions shown',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? BioColors.textSecondaryDark
                        : BioColors.textSecondaryLight,
                  ),
                ),
                const Spacer(),
                Text(
                  'NCERT Class 12 · Verified Offline',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : filtered.isEmpty
                    ? Center(
                        child: Text(
                          _savedOnly
                              ? 'No bookmarked questions yet.'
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
                        itemCount: filtered.length,
                        itemBuilder: (context, idx) {
                          final item = filtered[idx];
                          final picked = _selected[item.id];
                          final isRevealed =
                              _revealed.contains(item.id) || picked != null;
                          final isSaved = _bookmarked.contains(item.id);
                          final dc = _diffColor(item.difficulty);

                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? BioColors.surfaceDark
                                  : BioColors.surfaceLight,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: picked == null
                                    ? (isDark
                                        ? BioColors.borderDark
                                        : BioColors.borderLight)
                                    : (picked == item.correctIndex
                                        ? BioColors.primary
                                            .withValues(alpha: 0.65)
                                        : BioColors.error
                                            .withValues(alpha: 0.65)),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Top meta badges row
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
                                        'Q${(idx + 1).toString().padLeft(2, '0')}',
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
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 7, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: dc.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(7),
                                      ),
                                      child: Text(
                                        item.difficulty,
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          color: dc,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        item.sourceLabel,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: isDark
                                              ? BioColors.textSecondaryDark
                                              : BioColors.textSecondaryLight,
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      visualDensity: VisualDensity.compact,
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                      tooltip: 'Save question',
                                      onPressed: () {
                                        setState(() {
                                          if (isSaved) {
                                            _bookmarked.remove(item.id);
                                          } else {
                                            _bookmarked.add(item.id);
                                          }
                                        });
                                      },
                                      icon: Icon(
                                        isSaved
                                            ? Icons.bookmark_rounded
                                            : Icons.bookmark_border_rounded,
                                        color: isSaved ? accent : null,
                                        size: 20,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.chapterLabel,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: accent,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.question,
                                  style: const TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    height: 1.38,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                // 4 Interactive Options
                                ...List.generate(item.options.length, (oi) {
                                  final letter =
                                      String.fromCharCode(65 + oi); // A,B,C,D
                                  final isCorrect = oi == item.correctIndex;
                                  final isPicked = picked == oi;

                                  Color bg = isDark
                                      ? BioColors.surfaceElevatedDark
                                      : const Color(0xFFF3F4F6);
                                  Color borderCol = Colors.transparent;
                                  Color labelCol = isDark
                                      ? Colors.white
                                      : BioColors.textPrimaryLight;

                                  if (isRevealed && isCorrect) {
                                    bg = BioColors.primary
                                        .withValues(alpha: 0.16);
                                    borderCol = BioColors.primary;
                                    labelCol = BioColors.primary;
                                  } else if (isPicked && !isCorrect) {
                                    bg =
                                        BioColors.error.withValues(alpha: 0.16);
                                    borderCol = BioColors.error;
                                    labelCol = BioColors.error;
                                  }

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 7),
                                    child: TactileScale(
                                      onTap: () {
                                        setState(() {
                                          _selected[item.id] = oi;
                                          _revealed.add(item.id);
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 11, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: bg,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                            color: borderCol ==
                                                    Colors.transparent
                                                ? (isDark
                                                    ? BioColors.borderDark
                                                    : BioColors.borderLight)
                                                : borderCol,
                                            width: borderCol ==
                                                    Colors.transparent
                                                ? 0.9
                                                : 1.4,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 24,
                                              height: 24,
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                color: (isRevealed && isCorrect)
                                                    ? BioColors.primary
                                                    : (isPicked && !isCorrect)
                                                        ? BioColors.error
                                                        : accent.withValues(
                                                            alpha: 0.14),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Text(
                                                letter,
                                                style: TextStyle(
                                                  fontSize: 11.5,
                                                  fontWeight: FontWeight.w900,
                                                  color: (isRevealed &&
                                                              isCorrect) ||
                                                          (isPicked &&
                                                              !isCorrect)
                                                      ? Colors.black
                                                      : accent,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Text(
                                                item.options[oi],
                                                style: TextStyle(
                                                  fontSize: 13.2,
                                                  fontWeight: (isRevealed &&
                                                              isCorrect) ||
                                                          isPicked
                                                      ? FontWeight.w700
                                                      : FontWeight.w500,
                                                  color: labelCol,
                                                ),
                                              ),
                                            ),
                                            if (isRevealed && isCorrect)
                                              const Icon(
                                                Icons.check_circle_rounded,
                                                color: BioColors.primary,
                                                size: 18,
                                              )
                                            else if (isPicked && !isCorrect)
                                              const Icon(
                                                Icons.cancel_rounded,
                                                color: BioColors.error,
                                                size: 18,
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                                // Toggle Explanation Button
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: TextButton.icon(
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      visualDensity: VisualDensity.compact,
                                      foregroundColor: accent,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        if (_revealed.contains(item.id)) {
                                          _revealed.remove(item.id);
                                        } else {
                                          _revealed.add(item.id);
                                        }
                                      });
                                    },
                                    icon: Icon(
                                      isRevealed
                                          ? Icons.keyboard_arrow_up_rounded
                                          : Icons.lightbulb_outline_rounded,
                                      size: 18,
                                    ),
                                    label: Text(
                                      isRevealed
                                          ? 'Hide Explanation'
                                          : 'Show Explanation',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ),
                                // Upgraded Structured Explanation Panel
                                AnimatedSize(
                                  duration: const Duration(milliseconds: 220),
                                  curve: Curves.easeOut,
                                  child: isRevealed
                                      ? Container(
                                          margin: const EdgeInsets.only(top: 6),
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: isDark
                                                ? const Color(0xFF101915)
                                                : const Color(0xFFECFDF5),
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            border: Border(
                                              left: const BorderSide(
                                                color: BioColors.primary,
                                                width: 4,
                                              ),
                                              top: BorderSide(
                                                color: BioColors.primary
                                                    .withValues(alpha: 0.25),
                                              ),
                                              right: BorderSide(
                                                color: BioColors.primary
                                                    .withValues(alpha: 0.25),
                                              ),
                                              bottom: BorderSide(
                                                color: BioColors.primary
                                                    .withValues(alpha: 0.25),
                                              ),
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  const Icon(
                                                    Icons.verified_rounded,
                                                    color: BioColors.primary,
                                                    size: 16,
                                                  ),
                                                  const SizedBox(width: 6),
                                                  Expanded(
                                                    child: Text(
                                                      'Answer: ${String.fromCharCode(65 + item.correctIndex)} · ${item.correctOption}',
                                                      style: const TextStyle(
                                                        color:
                                                            BioColors.primary,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                        fontSize: 12.5,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 6),
                                              const Text(
                                                'EXPLANATION',
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w900,
                                                  letterSpacing: 0.7,
                                                  color: BioColors
                                                      .textSecondaryDark,
                                                ),
                                              ),
                                              const SizedBox(height: 3),
                                              Text(
                                                item.explanation,
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  height: 1.45,
                                                  color: isDark
                                                      ? Colors.white
                                                      : BioColors
                                                          .textPrimaryLight,
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 9,
                                                        vertical: 6),
                                                decoration: BoxDecoration(
                                                  color: BioColors.warning
                                                      .withValues(alpha: 0.14),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const Icon(
                                                      Icons.tips_and_updates_rounded,
                                                      color: BioColors.warning,
                                                      size: 14,
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        item.boardTip,
                                                        style: const TextStyle(
                                                          fontSize: 11.5,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color:
                                                              BioColors.warning,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      : const SizedBox.shrink(),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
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
