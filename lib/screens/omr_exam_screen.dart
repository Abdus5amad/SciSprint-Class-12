import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/mock_test_repository.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class OmrHubScreen extends StatefulWidget {
  final AppState appState;

  const OmrHubScreen({super.key, required this.appState});

  @override
  State<OmrHubScreen> createState() => _OmrHubScreenState();
}

class _OmrHubScreenState extends State<OmrHubScreen> {
  /// null == Combined PCB
  BioSubject? _selectedSubject;
  int _questionCount = 20; // 20, 40, 60
  String _difficulty = 'mixed'; // easy, medium, hard, mixed
  bool _timed = true;
  int _selectedSet = 1; // 1..10
  bool _loading = false;

  String get _subjectKey => _selectedSubject?.code ?? 'combined_pcb';
  String get _currentSetId => 'omr_${_subjectKey}_set${_selectedSet.toString().padLeft(2, '0')}';
  String get _subjectTitle => _selectedSubject?.label ?? 'Combined PCB';

  Future<void> _startSelectedSet() async {
    setState(() => _loading = true);
    try {
      final qs = await MockTestRepository.instance.buildOmrQuestions(
        subject: _selectedSubject,
        setNumber: _selectedSet,
        questionCount: _questionCount,
        difficultyFilter: _difficulty,
      );
      if (!mounted) return;
      if (qs.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No verified questions available for this selection.')),
        );
        return;
      }
      final setLabel = 'Set ${_selectedSet.toString().padLeft(2, '0')}';
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => OmrSheetExamScreen(
            setId: _currentSetId,
            title: '$_subjectTitle · $setLabel',
            subject: _selectedSubject ?? BioSubject.biology,
            subjectCode: _subjectKey,
            questions: qs,
            durationSeconds: _timed ? qs.length * 60 : null,
            appState: widget.appState,
          ),
        ),
      );
      if (mounted) setState(() {});
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lastAttempt = widget.appState.omrResults.isNotEmpty
        ? widget.appState.omrResults.first
        : null;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('OMR Practice Mode', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
            Text(
              'Board-exam style digital bubble sheet',
              style: TextStyle(fontSize: 11.5, color: BioColors.textSecondaryDark, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // Last OMR attempt banner
          if (lastAttempt != null) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: BioColors.primary.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.history_rounded,
                          color: BioColors.primary, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'LAST OMR ATTEMPT',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: BioColors.primary,
                              letterSpacing: 0.6,
                            ),
                          ),
                          Text(
                            lastAttempt.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 14),
                          ),
                          Text(
                            'Score: ${lastAttempt.score}/${lastAttempt.maxScore} · Accuracy ${lastAttempt.accuracy.round()}%',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Subject Selection (4 options)
          const _Label('SUBJECT'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _SelectChip(
                label: 'Combined PCB',
                selected: _selectedSubject == null,
                color: BioColors.primary,
                onTap: () => setState(() => _selectedSubject = null),
              ),
              ...BioSubject.values.map((s) => _SelectChip(
                    label: s.label,
                    selected: _selectedSubject == s,
                    color: s.color,
                    onTap: () => setState(() => _selectedSubject = s),
                  )),
            ],
          ),
          const SizedBox(height: 16),

          // Number of Questions
          const _Label('NUMBER OF QUESTIONS'),
          Row(
            children: [20, 40, 60].map((n) {
              final sel = _questionCount == n;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: n == 20 ? 0 : 4,
                    right: n == 60 ? 0 : 4,
                  ),
                  child: _SelectChip(
                    label: '$n Qs',
                    selected: sel,
                    color: BioColors.primary,
                    expand: true,
                    onTap: () => setState(() => _questionCount = n),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Difficulty & Mode
          const _Label('DIFFICULTY'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              ('easy', 'Easy'),
              ('medium', 'Medium'),
              ('hard', 'Hard'),
              ('mixed', 'Mixed'),
            ]
                .map((d) => _SelectChip(
                      label: d.$2,
                      selected: _difficulty == d.$1,
                      color: BioColors.chemistry,
                      onTap: () => setState(() => _difficulty = d.$1),
                    ))
                .toList(),
          ),
          const SizedBox(height: 16),

          const _Label('EXAMINATION MODE'),
          Row(
            children: [
              Expanded(
                child: _SelectChip(
                  label: 'Timed (${_questionCount}m)',
                  selected: _timed,
                  color: BioColors.physics,
                  expand: true,
                  onTap: () => setState(() => _timed = true),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SelectChip(
                  label: 'Untimed Practice',
                  selected: !_timed,
                  color: BioColors.physics,
                  expand: true,
                  onTap: () => setState(() => _timed = false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // 10 Examination Sets
          Row(
            children: [
              Text(
                '$_subjectTitle · 10 Exam Sets',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontSize: 16.5),
              ),
              const Spacer(),
              const Text(
                'NCERT Practice Bank',
                style: TextStyle(fontSize: 11, color: BioColors.primary, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            _selectedSubject == null
                ? 'Balanced Bio + Chem + Phy · Unique verified questions per attempt.'
                : '40 disjoint verified Qs per set (selecting 60 pulls 20 extra unique Qs from $_subjectTitle).',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 11.8),
          ),
          const SizedBox(height: 10),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 10,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.75,
            ),
            itemBuilder: (_, idx) {
              final setNum = idx + 1;
              final sid = 'omr_${_subjectKey}_set${setNum.toString().padLeft(2, '0')}';
              final stats = widget.appState.omrSetStats(sid);
              final isSelected = _selectedSet == setNum;
              final accent = _selectedSubject?.color ?? BioColors.primary;

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => setState(() => _selectedSet = setNum),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? accent.withValues(alpha: 0.14)
                        : BioColors.surfaceDark,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? accent : BioColors.borderDark,
                      width: isSelected ? 1.8 : 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Set ${setNum.toString().padLeft(2, '0')}',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                              color: isSelected ? accent : Colors.white,
                            ),
                          ),
                          const Spacer(),
                          if (stats.attempts > 0)
                            const Icon(Icons.check_circle_rounded,
                                size: 16, color: BioColors.primary),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        stats.attempts == 0
                            ? 'Not attempted'
                            : 'Best: ${stats.bestScore}/${stats.maxScore} · ${stats.attempts} try',
                        style: const TextStyle(
                          fontSize: 11.2,
                          color: BioColors.textSecondaryDark,
                        ),
                      ),
                      if (stats.attempts > 0)
                        Text(
                          'Last: ${stats.lastScore}/${stats.maxScore}',
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: BioColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),

          // Primary Start OMR Sheet Button
          FilledButton.icon(
            onPressed: _loading ? null : _startSelectedSet,
            icon: _loading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.black),
                  )
                : const Icon(Icons.radio_button_checked_rounded),
            label: Text(
              'Start OMR Sheet · Set ${_selectedSet.toString().padLeft(2, '0')} ($_questionCount Qs)',
            ),
            style: FilledButton.styleFrom(
              backgroundColor: BioColors.primary,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 15),
              textStyle:
                  const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.7,
          color: BioColors.textSecondaryDark,
        ),
      ),
    );
  }
}

class _SelectChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color color;
  final bool expand;
  final VoidCallback onTap;

  const _SelectChip({
    required this.label,
    required this.selected,
    required this.color,
    this.expand = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        alignment: expand ? Alignment.center : null,
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? color : BioColors.surfaceDark,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? color : BioColors.borderDark,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.black : Colors.white,
          ),
        ),
      ),
    );
  }
}

class OmrSheetExamScreen extends StatefulWidget {
  final String setId;
  final String title;
  final BioSubject subject;
  final String subjectCode;
  final List<BioQuestion> questions;
  final int? durationSeconds; // null = untimed
  final AppState appState;

  const OmrSheetExamScreen({
    super.key,
    required this.setId,
    required this.title,
    required this.subject,
    required this.subjectCode,
    required this.questions,
    required this.durationSeconds,
    required this.appState,
  });

  @override
  State<OmrSheetExamScreen> createState() => _OmrSheetExamScreenState();
}

class _OmrSheetExamScreenState extends State<OmrSheetExamScreen> {
  final Map<int, int> _answers = {};
  final Set<int> _marked = {};
  final ScrollController _paletteCtrl = ScrollController();
  late final DateTime _startTime;
  int _activeIdx = 0;
  int _elapsed = 0;
  bool _submitted = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _submitted) return;
      final nowElapsed = DateTime.now().difference(_startTime).inSeconds;
      if (widget.durationSeconds != null &&
          nowElapsed >= widget.durationSeconds!) {
        _elapsed = widget.durationSeconds!;
        _evaluate();
      } else {
        setState(() => _elapsed = nowElapsed);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _paletteCtrl.dispose();
    super.dispose();
  }

  String _fmt(int s) {
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final r = (s % 60).toString().padLeft(2, '0');
    return '$m:$r';
  }

  void _jumpTo(int i) {
    setState(() => _activeIdx = i.clamp(0, widget.questions.length - 1));
    if (_paletteCtrl.hasClients) {
      final target = (i * 46.0 - 100).clamp(0.0, _paletteCtrl.position.maxScrollExtent);
      _paletteCtrl.animateTo(
        target,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    }
  }

  Future<bool> _confirmLeave() async {
    if (_submitted) return true;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Exit OMR Exam?'),
        content: const Text('Your current attempt has not been submitted yet.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Stay')),
          FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Leave')),
        ],
      ),
    );
    return ok ?? false;
  }

  Future<void> _confirmSubmit() async {
    final total = widget.questions.length;
    final answered = _answers.length;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Submit OMR Sheet?'),
        content: Text(
          'Total Questions: $total\nAnswered: $answered\nUnanswered: ${total - answered}\nMarked for review: ${_marked.length}',
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Continue')),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: BioColors.primary,
              foregroundColor: Colors.black,
            ),
            child: const Text('Submit & Evaluate'),
          ),
        ],
      ),
    );
    if (ok == true) _evaluate();
  }

  void _evaluate() {
    if (_submitted) return;
    _timer?.cancel();
    _elapsed = DateTime.now().difference(_startTime).inSeconds;

    int correct = 0;
    int incorrect = 0;
    int unattempted = 0;
    final weakTopics = <String>{};

    for (int i = 0; i < widget.questions.length; i++) {
      final q = widget.questions[i];
      final pick = _answers[i];
      if (pick == null) {
        unattempted++;
      } else if (pick == q.correctIndex) {
        correct++;
        widget.appState.recordQuestionAttempt(questionId: q.id, isCorrect: true);
      } else {
        incorrect++;
        weakTopics.add(q.topicId);
        widget.appState.recordQuestionAttempt(questionId: q.id, isCorrect: false);
      }
    }

    widget.appState.saveOmrResult(
      TestResult(
        id: 'omr_${DateTime.now().millisecondsSinceEpoch}',
        setId: widget.setId,
        title: widget.title,
        subjectCode: widget.subjectCode,
        totalQuestions: widget.questions.length,
        correct: correct,
        incorrect: incorrect,
        unattempted: unattempted,
        score: correct * 4 - incorrect,
        secondsTaken: _elapsed,
        completedAt: DateTime.now(),
        weakTopicIds: weakTopics.toList(),
      ),
    );
    setState(() => _submitted = true);
  }

  @override
  Widget build(BuildContext context) {
    if (_submitted) {
      return _OmrResultScreen(
        title: widget.title,
        questions: widget.questions,
        answers: _answers,
        secondsTaken: _elapsed,
        onRetry: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => OmrSheetExamScreen(
                setId: widget.setId,
                title: widget.title,
                subject: widget.subject,
                subjectCode: widget.subjectCode,
                questions: widget.questions,
                durationSeconds: widget.durationSeconds,
                appState: widget.appState,
              ),
            ),
          );
        },
      );
    }

    final q = widget.questions[_activeIdx];
    final chosen = _answers[_activeIdx];
    final isMarked = _marked.contains(_activeIdx);
    final remaining = widget.durationSeconds != null
        ? (widget.durationSeconds! - _elapsed).clamp(0, widget.durationSeconds!)
        : null;
    final lowTime = remaining != null && remaining < 60;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await _confirmLeave();
        if (leave && context.mounted) Navigator.of(context).pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('OMR Sheet',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              Text(
                '${_answers.length}/${widget.questions.length} answered',
                style: const TextStyle(
                    fontSize: 11, color: BioColors.primary, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          actions: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(right: 6),
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: (lowTime ? BioColors.error : BioColors.surfaceElevatedDark),
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                      color: lowTime ? BioColors.error : BioColors.borderDark),
                ),
                child: Text(
                  remaining != null ? _fmt(remaining) : _fmt(_elapsed),
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: lowTime ? Colors.white : BioColors.primary,
                  ),
                ),
              ),
            ),
            TextButton(
              onPressed: _confirmSubmit,
              child: const Text(
                'Submit',
                style: TextStyle(
                    color: BioColors.primary, fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            // Horizontal Numbered Question Palette
            SizedBox(
              height: 52,
              child: ListView.separated(
                controller: _paletteCtrl,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                itemCount: widget.questions.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final cur = i == _activeIdx;
                  final ans = _answers.containsKey(i);
                  final rev = _marked.contains(i);
                  Color bg = BioColors.surfaceDark;
                  Color fg = BioColors.textSecondaryDark;
                  if (rev) {
                    bg = BioColors.reviewPurple;
                    fg = Colors.white;
                  } else if (ans) {
                    bg = BioColors.primary;
                    fg = Colors.black;
                  }
                  return InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => _jumpTo(i),
                    child: Container(
                      width: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: cur ? Colors.white : BioColors.borderDark,
                          width: cur ? 2 : 1,
                        ),
                      ),
                      child: Text(
                        '${i + 1}',
                        style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                            color: fg),
                      ),
                    ),
                  );
                },
              ),
            ),
            const Divider(height: 1),

            // Active Question Card with Large Circular OMR Bubbles
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Row(
                    children: [
                      Chip(
                        label: Text('Q${_activeIdx + 1} · ${q.subject.shortLabel}'),
                        visualDensity: VisualDensity.compact,
                      ),
                      const SizedBox(width: 6),
                      Chip(
                        label: Text(q.sourceLabel, style: const TextStyle(fontSize: 10.5)),
                        visualDensity: VisualDensity.compact,
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Mark for review',
                        onPressed: () {
                          setState(() {
                            if (!_marked.add(_activeIdx)) {
                              _marked.remove(_activeIdx);
                            }
                          });
                        },
                        icon: Icon(
                          isMarked
                              ? Icons.flag_rounded
                              : Icons.outlined_flag_rounded,
                          color: isMarked
                              ? BioColors.reviewPurple
                              : BioColors.textSecondaryDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Text(
                        q.prompt,
                        style: const TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          height: 1.48,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 4 Large Circular A/B/C/D Bubbles
                  ...q.options.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final text = entry.value;
                    final filled = chosen == idx;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => setState(() => _answers[_activeIdx] = idx),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 140),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 13),
                          decoration: BoxDecoration(
                            color: filled
                                ? BioColors.primary.withValues(alpha: 0.14)
                                : BioColors.surfaceDark,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: filled
                                  ? BioColors.primary
                                  : BioColors.borderDark,
                              width: filled ? 1.8 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: filled
                                      ? BioColors.primary
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: filled
                                        ? BioColors.primary
                                        : BioColors.textSecondaryDark,
                                    width: 2,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  String.fromCharCode(65 + idx),
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    color: filled
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  text,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 10),
            child: Row(
              children: [
                OutlinedButton(
                  onPressed: _activeIdx == 0
                      ? null
                      : () => _jumpTo(_activeIdx - 1),
                  child: const Text('Prev'),
                ),
                const Spacer(),
                TextButton(
                  onPressed: chosen == null
                      ? null
                      : () => setState(() => _answers.remove(_activeIdx)),
                  child: const Text('Clear'),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: _activeIdx + 1 < widget.questions.length
                      ? () => _jumpTo(_activeIdx + 1)
                      : _confirmSubmit,
                  style: FilledButton.styleFrom(
                    backgroundColor: BioColors.primary,
                    foregroundColor: Colors.black,
                  ),
                  child: Text(_activeIdx + 1 < widget.questions.length
                      ? 'Next'
                      : 'Submit'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OmrResultScreen extends StatefulWidget {
  final String title;
  final List<BioQuestion> questions;
  final Map<int, int> answers;
  final int secondsTaken;
  final VoidCallback onRetry;

  const _OmrResultScreen({
    required this.title,
    required this.questions,
    required this.answers,
    required this.secondsTaken,
    required this.onRetry,
  });

  @override
  State<_OmrResultScreen> createState() => _OmrResultScreenState();
}

class _OmrResultScreenState extends State<_OmrResultScreen> {
  bool _incorrectOnly = false;

  String _fmt(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    int correct = 0;
    int incorrect = 0;
    int skipped = 0;
    final bySubject = <BioSubject, (int ok, int total)>{};

    for (int i = 0; i < widget.questions.length; i++) {
      final q = widget.questions[i];
      final pick = widget.answers[i];
      final prev = bySubject[q.subject] ?? (0, 0);
      final isRight = pick == q.correctIndex;
      if (pick == null) {
        skipped++;
      } else if (isRight) {
        correct++;
      } else {
        incorrect++;
      }
      bySubject[q.subject] = (prev.$1 + (isRight ? 1 : 0), prev.$2 + 1);
    }

    final total = widget.questions.length;
    final marks = correct * 4 - incorrect;
    final maxMarks = total * 4;
    final acc = (correct + incorrect) == 0
        ? 0.0
        : (correct / (correct + incorrect)) * 100.0;

    final visibleIndices = List.generate(total, (i) => i).where((i) {
      if (!_incorrectOnly) return true;
      final pick = widget.answers[i];
      return pick != null && pick != widget.questions[i].correctIndex;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('OMR Result')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    '$marks / $maxMarks',
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: BioColors.primary,
                    ),
                  ),
                  const Text('Total Score (+4 Correct / −1 Incorrect)'),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      _Metric('Correct', '$correct', BioColors.success),
                      _Metric('Incorrect', '$incorrect', BioColors.error),
                      _Metric('Skipped', '$skipped', BioColors.textSecondaryDark),
                      _Metric('Accuracy', '${acc.round()}%', BioColors.primary),
                      _Metric('Time', _fmt(widget.secondsTaken), BioColors.chemistry),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          if (bySubject.length > 1) ...[
            const _Label('SUBJECT-WISE PERFORMANCE'),
            Card(
              child: Column(
                children: bySubject.entries.map((e) {
                  final pct = e.value.$2 == 0 ? 0.0 : e.value.$1 / e.value.$2;
                  return ListTile(
                    dense: true,
                    leading: Icon(e.key.icon, color: e.key.color),
                    title: Text(e.key.label,
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    trailing: Text(
                      '${e.value.$1}/${e.value.$2} (${(pct * 100).round()}%)',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: e.key.color,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 14),
          ],

          Row(
            children: [
              ChoiceChip(
                label: Text('All Answers ($total)'),
                selected: !_incorrectOnly,
                onSelected: (_) => setState(() => _incorrectOnly = false),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text('Incorrect ($incorrect)'),
                selected: _incorrectOnly,
                onSelected: (_) => setState(() => _incorrectOnly = true),
              ),
            ],
          ),
          const SizedBox(height: 10),

          ...visibleIndices.map((i) {
            final q = widget.questions[i];
            final pick = widget.answers[i];
            final ok = pick == q.correctIndex;
            final ch = findChapterById(q.chapterId);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            pick == null
                                ? Icons.remove_circle_outline_rounded
                                : (ok
                                    ? Icons.check_circle_rounded
                                    : Icons.cancel_rounded),
                            color: pick == null
                                ? BioColors.textSecondaryDark
                                : (ok ? BioColors.success : BioColors.error),
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Q${i + 1}. ${q.prompt}',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${q.sourceLabel} · ${ch?.title ?? q.subject.label}',
                        style: const TextStyle(
                            fontSize: 11, color: BioColors.textSecondaryDark),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Correct: ${q.answer}',
                        style: const TextStyle(
                          color: BioColors.success,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      if (pick != null && !ok)
                        Text(
                          'Your answer: ${q.options[pick]}',
                          style: const TextStyle(
                              color: BioColors.error, fontSize: 12.5),
                        ),
                      const SizedBox(height: 4),
                      Text(q.explanation,
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: widget.onRetry,
                  child: const Text('Retry Set'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: FilledButton.styleFrom(
                    backgroundColor: BioColors.primary,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _Metric(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: BioColors.surfaceElevatedDark,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(value,
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w800, color: color)),
          Text(label,
              style: const TextStyle(
                  fontSize: 11, color: BioColors.textSecondaryDark)),
        ],
      ),
    );
  }
}
