import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../data/pyq_board_repository.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/pyq_question_card.dart';

/// Timed **Board Exam Mode** reusing [PyqQuestionCard] with zero answer reveal
/// before submission, question palette, mark-for-review, and full analysis.
class PyqExamScreen extends StatefulWidget {
  final BioSubject subject;
  final String title;
  final List<PyqBoardItem> questions;
  final AppState? appState;

  const PyqExamScreen({
    super.key,
    required this.subject,
    required this.title,
    required this.questions,
    this.appState,
  });

  @override
  State<PyqExamScreen> createState() => _PyqExamScreenState();
}

class _PyqExamScreenState extends State<PyqExamScreen> {
  final Map<String, int> _answers = {};
  final Set<String> _review = {};
  final Set<String> _localBookmarks = {};

  int _currentIndex = 0;
  bool _submitted = false;
  late int _totalSeconds;
  late int _remainingSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _totalSeconds = (widget.questions.length * 60).clamp(60, 3600);
    _remainingSeconds = _totalSeconds;
    if (widget.questions.isNotEmpty) {
      _timer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (!mounted || _submitted) {
          t.cancel();
          return;
        }
        if (_remainingSeconds <= 1) {
          t.cancel();
          _finishExam();
        } else {
          setState(() => _remainingSeconds -= 1);
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  bool _isBookmarked(String id) {
    return widget.appState?.savedQuestionIds.contains(id) ??
        _localBookmarks.contains(id);
  }

  void _toggleBookmark(String id) {
    final state = widget.appState;
    if (state != null) {
      state.toggleQuestionBookmark(id);
      setState(() {});
    } else {
      setState(() {
        if (!_localBookmarks.add(id)) {
          _localBookmarks.remove(id);
        }
      });
    }
  }

  void _finishExam() {
    if (_submitted) return;
    _timer?.cancel();
    final elapsed = (_totalSeconds - _remainingSeconds).clamp(1, _totalSeconds);
    int correct = 0;
    int incorrect = 0;
    final weakChapters = <String>[];
    final state = widget.appState;

    for (final q in widget.questions) {
      final pick = _answers[q.id];
      if (pick == null) continue;
      final ok = pick == q.correctIndex;
      if (ok) {
        correct++;
      } else {
        incorrect++;
        if (!weakChapters.contains(q.chapterLabel)) {
          weakChapters.add(q.chapterLabel);
        }
      }
      state?.recordPyqAnswer(
        questionId: q.id,
        selectedIndex: pick,
        isCorrect: ok,
      );
    }

    if (state != null && widget.questions.isNotEmpty) {
      state.savePyqExamResult(
        TestResult(
          id: 'pyq_exam_${DateTime.now().millisecondsSinceEpoch}',
          setId: 'pyq_${widget.subject.code}',
          title: widget.title,
          subjectCode: widget.subject.code,
          totalQuestions: widget.questions.length,
          correct: correct,
          incorrect: incorrect,
          unattempted: widget.questions.length - correct - incorrect,
          score: correct,
          secondsTaken: elapsed,
          completedAt: DateTime.now(),
          weakTopicIds: weakChapters.take(5).toList(),
        ),
      );
    }

    setState(() => _submitted = true);
  }

  Future<void> _confirmSubmit() async {
    final unanswered = widget.questions.length - _answers.length;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Submit Board Exam?'),
        content: Text(
          unanswered > 0
              ? 'You have $unanswered unanswered question(s). Submit now to view your score and explanations?'
              : 'All ${widget.questions.length} questions answered. Ready to submit?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Continue Exam'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Submit'),
          ),
        ],
      ),
    );
    if (ok == true) _finishExam();
  }

  void _openPalette() {
    final accent = widget.subject.color;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: BioColors.surfaceDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'Question Palette',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                  const Spacer(),
                  Text(
                    '${_answers.length}/${widget.questions.length} answered',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _LegendDot(color: BioColors.primary, label: 'Answered'),
                  const SizedBox(width: 12),
                  _LegendDot(color: BioColors.warning, label: 'Review'),
                  const SizedBox(width: 12),
                  _LegendDot(
                    color: BioColors.surfaceElevatedDark,
                    label: 'Unvisited',
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 280),
                child: GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 6,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemCount: widget.questions.length,
                  itemBuilder: (_, idx) {
                    final q = widget.questions[idx];
                    final isCurrent = idx == _currentIndex;
                    final isRev = _review.contains(q.id);
                    final isAns = _answers.containsKey(q.id);
                    Color bg = BioColors.surfaceElevatedDark;
                    if (isRev) {
                      bg = BioColors.warning;
                    } else if (isAns) {
                      bg = BioColors.primary;
                    }
                    return InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        setState(() => _currentIndex = idx);
                      },
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(10),
                          border: isCurrent
                              ? Border.all(color: Colors.white, width: 2)
                              : null,
                        ),
                        child: Text(
                          '${idx + 1}',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w900,
                            color: (isRev || isAns)
                                ? Colors.black
                                : Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.subject.color;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (widget.questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: const Center(child: Text('No questions available for exam.')),
      );
    }

    if (_submitted) {
      int correct = 0;
      int incorrect = 0;
      for (final q in widget.questions) {
        final pick = _answers[q.id];
        if (pick == null) continue;
        if (pick == q.correctIndex) {
          correct++;
        } else {
          incorrect++;
        }
      }
      final unanswered = widget.questions.length - correct - incorrect;
      final elapsed = (_totalSeconds - _remainingSeconds).clamp(1, _totalSeconds);
      final acc = ((correct / widget.questions.length) * 100).round();

      return Scaffold(
        appBar: AppBar(title: const Text('Board Exam Result')),
        body: ListView.builder(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 28),
          itemCount: widget.questions.length + 1,
          itemBuilder: (ctx, idx) {
            if (idx == 0) {
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      accent.withValues(alpha: isDark ? 0.25 : 0.14),
                      isDark ? BioColors.surfaceDark : BioColors.surfaceLight,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: accent.withValues(alpha: 0.4)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: accent,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$correct / ${widget.questions.length} Marks ($acc% Accuracy)',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _ResultChip(
                          label: 'Correct',
                          value: '$correct',
                          color: BioColors.primary,
                        ),
                        const SizedBox(width: 8),
                        _ResultChip(
                          label: 'Wrong',
                          value: '$incorrect',
                          color: BioColors.error,
                        ),
                        const SizedBox(width: 8),
                        _ResultChip(
                          label: 'Skipped',
                          value: '$unanswered',
                          color: BioColors.textSecondaryDark,
                        ),
                        const SizedBox(width: 8),
                        _ResultChip(
                          label: 'Time',
                          value: _formatTime(elapsed),
                          color: BioColors.warning,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'DETAILED ANSWER REVIEW',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.7,
                        color: BioColors.textSecondaryDark,
                      ),
                    ),
                  ],
                ),
              );
            }
            final q = widget.questions[idx - 1];
            return PyqQuestionCard(
              key: ValueKey('review_${q.id}'),
              item: q,
              displayNumber: idx,
              accent: accent,
              selectedOption: _answers[q.id],
              showExplanation: true,
              examMode: false,
              isBookmarked: _isBookmarked(q.id),
              onSelectOption: (_) {},
              onToggleBookmark: () => _toggleBookmark(q.id),
            );
          },
        ),
      );
    }

    final current = widget.questions[_currentIndex];
    final lowTime = _remainingSeconds <= 120;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Exit Board Exam?'),
            content: const Text('Your current exam session will be discarded.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Stay'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: const Text('Exit'),
              ),
            ],
          ),
        );
        if (leave == true && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title, overflow: TextOverflow.ellipsis),
          actions: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: (lowTime ? BioColors.error : accent)
                    .withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _formatTime(_remainingSeconds),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  color: lowTime ? BioColors.error : accent,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            IconButton(
              tooltip: 'Question Palette',
              onPressed: _openPalette,
              icon: const Icon(Icons.grid_view_rounded),
            ),
          ],
        ),
        body: Column(
          children: [
            LinearProgressIndicator(
              value: (_currentIndex + 1) / widget.questions.length,
              minHeight: 3,
              backgroundColor: BioColors.surfaceElevatedDark,
              color: accent,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                child: PyqQuestionCard(
                  key: ValueKey('exam_${current.id}'),
                  item: current,
                  displayNumber: _currentIndex + 1,
                  accent: accent,
                  selectedOption: _answers[current.id],
                  showExplanation: false,
                  examMode: true,
                  isBookmarked: _isBookmarked(current.id),
                  isMarkedForReview: _review.contains(current.id),
                  onSelectOption: (oi) {
                    setState(() => _answers[current.id] = oi);
                  },
                  onToggleBookmark: () => _toggleBookmark(current.id),
                  onToggleReview: () {
                    setState(() {
                      if (!_review.add(current.id)) {
                        _review.remove(current.id);
                      }
                    });
                  },
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                decoration: BoxDecoration(
                  color: isDark ? BioColors.surfaceDark : BioColors.surfaceLight,
                  border: Border(
                    top: BorderSide(
                      color: isDark ? BioColors.borderDark : BioColors.borderLight,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: _currentIndex > 0
                          ? () => setState(() => _currentIndex -= 1)
                          : null,
                      icon: const Icon(Icons.chevron_left_rounded, size: 18),
                      label: const Text('Prev'),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: Colors.black,
                        ),
                        onPressed: _confirmSubmit,
                        child: Text(
                          'Submit (${_answers.length}/${widget.questions.length})',
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: _currentIndex < widget.questions.length - 1
                          ? () => setState(() => _currentIndex += 1)
                          : null,
                      icon: const Icon(Icons.chevron_right_rounded, size: 18),
                      label: const Text('Next'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ResultChip({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: color,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
                color: BioColors.textSecondaryDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: BioColors.textSecondaryDark,
          ),
        ),
      ],
    );
  }
}
