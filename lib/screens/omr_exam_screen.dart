import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../data/mock_test_repository.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_selector.dart';

class OmrHubScreen extends StatefulWidget {
  final AppState appState;

  const OmrHubScreen({super.key, required this.appState});

  @override
  State<OmrHubScreen> createState() => _OmrHubScreenState();
}

class _OmrHubScreenState extends State<OmrHubScreen> {
  BioSubject _subject = BioSubject.biology;
  bool _loading = false;

  Future<void> _startOmr({bool fullPcb = false}) async {
    setState(() => _loading = true);
    try {
      final meta = fullPcb
          ? await MockTestRepository.instance.buildFullPcbMockTest()
          : (await MockTestRepository.instance.getMockTests(_subject)).first;
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => OmrSheetExamScreen(
            title: fullPcb ? 'Full PCB OMR Exam' : '${_subject.label} OMR Sheet',
            subject: fullPcb ? BioSubject.biology : _subject,
            questions: meta.questions.take(20).toList(),
            durationSeconds: 20 * 60,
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
    final history = widget.appState.omrResults;
    return Scaffold(
      appBar: AppBar(title: const Text('Digital OMR Practice')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF103827), Color(0xFF0A1F18)],
              ),
              border: Border.all(
                color: BioColors.primary.withValues(alpha: 0.35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'COMPETITIVE OMR SIMULATOR',
                  style: TextStyle(
                    color: BioColors.primary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'NEET-Style Bubble Sheet (+4 / −1)',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Tap real A, B, C, D bubbles, mark for review, clear answers, track countdown timer, and get instant evaluated marks.',
                  style: TextStyle(
                      color: BioColors.textSecondaryDark, fontSize: 12.5),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: _loading ? null : () => _startOmr(fullPcb: true),
                  icon: const Icon(Icons.radio_button_checked_rounded, size: 18),
                  label: const Text('Start Full PCB OMR (20 Qs)'),
                  style: FilledButton.styleFrom(
                    backgroundColor: BioColors.primary,
                    foregroundColor: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SubjectSelectorBar(
            selected: _subject,
            onChanged: (s) => setState(() => _subject = s),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: _subject.color.withValues(alpha: 0.16),
                child: Icon(_subject.icon, color: _subject.color),
              ),
              title: Text('${_subject.label} OMR Sheet',
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('20 MCQs · 20 Minutes · +4 / −1 Marking'),
              trailing: FilledButton.tonal(
                onPressed: _loading ? null : () => _startOmr(fullPcb: false),
                child: const Text('Start'),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('OMR Test History',
              style:
                  Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 17)),
          const SizedBox(height: 10),
          if (history.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'No OMR attempts yet. Complete your first bubble sheet to track marks and accuracy here.',
                ),
              ),
            )
          else
            ...history.take(10).map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.fact_check_rounded,
                        color: r.accuracy >= 70
                            ? BioColors.primary
                            : BioColors.warning,
                      ),
                      title: Text(r.title,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Text(
                        '${r.correct}✓ · ${r.incorrect}✗ · ${r.unattempted} skipped · ${r.secondsTaken}s',
                      ),
                      trailing: Text(
                        '${r.accuracy.round()}%',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: r.accuracy >= 70
                              ? BioColors.primary
                              : BioColors.warning,
                        ),
                      ),
                    ),
                  ),
                )),
        ],
      ),
    );
  }
}

class OmrSheetExamScreen extends StatefulWidget {
  final String title;
  final BioSubject subject;
  final List<BioQuestion> questions;
  final int durationSeconds;
  final AppState appState;

  const OmrSheetExamScreen({
    super.key,
    required this.title,
    required this.subject,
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
  int _activeIdx = 0;
  int _elapsed = 0;
  bool _submitted = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _submitted) return;
      if (_elapsed + 1 >= widget.durationSeconds) {
        _evaluate();
      } else {
        setState(() => _elapsed++);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _fmt(int s) {
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final r = (s % 60).toString().padLeft(2, '0');
    return '$m:$r';
  }

  Future<void> _confirmSubmit() async {
    final attempted = _answers.length;
    final total = widget.questions.length;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Submit OMR Sheet?'),
        content: Text(
          'Attempted: $attempted / $total\nUnanswered: ${total - attempted}\nMarked for review: ${_marked.length}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: BioColors.primary,
              foregroundColor: Colors.black,
            ),
            child: const Text('Evaluate OMR'),
          ),
        ],
      ),
    );
    if (ok == true) _evaluate();
  }

  void _evaluate() {
    if (_submitted) return;
    _timer?.cancel();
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
        title: widget.title,
        subjectCode: widget.subject.code,
        totalQuestions: widget.questions.length,
        correct: correct,
        incorrect: incorrect,
        unattempted: unattempted,
        secondsTaken: _elapsed,
        completedAt: DateTime.now(),
        weakTopicIds: weakTopics.toList(),
      ),
    );
    setState(() => _submitted = true);
  }

  @override
  Widget build(BuildContext context) {
    if (_submitted) return _buildScorecard(context);

    final remaining =
        (widget.durationSeconds - _elapsed).clamp(0, widget.durationSeconds);
    final activeQ = widget.questions[_activeIdx];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontSize: 16)),
        actions: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: (remaining < 60 ? BioColors.error : BioColors.primary)
                    .withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _fmt(remaining),
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: remaining < 60 ? BioColors.error : BioColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Active Question Prompt Preview
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(14, 6, 14, 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: BioColors.surfaceElevatedDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: BioColors.primary.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Q${_activeIdx + 1}',
                      style: const TextStyle(
                        color: BioColors.primary,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                    const Spacer(),
                    if (_answers.containsKey(_activeIdx))
                      TextButton(
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                        onPressed: () =>
                            setState(() => _answers.remove(_activeIdx)),
                        child: const Text('Clear',
                            style: TextStyle(fontSize: 12)),
                      ),
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      onPressed: () {
                        setState(() {
                          if (!_marked.add(_activeIdx)) {
                            _marked.remove(_activeIdx);
                          }
                        });
                      },
                      icon: Icon(
                        _marked.contains(_activeIdx)
                            ? Icons.flag_rounded
                            : Icons.outlined_flag_rounded,
                        size: 16,
                        color: _marked.contains(_activeIdx)
                            ? BioColors.reviewPurple
                            : null,
                      ),
                      label: Text(
                        _marked.contains(_activeIdx) ? 'Marked' : 'Review',
                        style: TextStyle(
                          fontSize: 12,
                          color: _marked.contains(_activeIdx)
                              ? BioColors.reviewPurple
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  activeQ.prompt,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                ...activeQ.options.asMap().entries.map((e) => Text(
                      '${String.fromCharCode(65 + e.key)}. ${e.value}',
                      style: const TextStyle(
                          color: BioColors.textSecondaryDark, fontSize: 12),
                    )),
              ],
            ),
          ),

          // Scrollable Digital OMR Bubble Sheet
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 16),
              itemCount: widget.questions.length,
              itemBuilder: (_, i) {
                final selected = _answers[i];
                final isMarked = _marked.contains(i);
                final isActive = i == _activeIdx;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 7),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => setState(() => _activeIdx = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 9),
                      decoration: BoxDecoration(
                        color: isActive
                            ? BioColors.surfaceElevatedDark
                            : BioColors.surfaceDark,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isActive
                              ? BioColors.primary
                              : (isMarked
                                  ? BioColors.reviewPurple
                                  : BioColors.borderDark),
                          width: isActive ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 38,
                            child: Text(
                              '${(i + 1).toString().padLeft(2, '0')}.',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: isMarked
                                    ? BioColors.reviewPurple
                                    : (selected != null
                                        ? BioColors.primary
                                        : Colors.white),
                              ),
                            ),
                          ),
                          ...List.generate(4, (optIdx) {
                            final filled = selected == optIdx;
                            return Expanded(
                              child: Center(
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(20),
                                  onTap: () {
                                    setState(() {
                                      _activeIdx = i;
                                      _answers[i] = optIdx;
                                    });
                                  },
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 140),
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: filled
                                          ? BioColors.primary
                                          : Colors.transparent,
                                      border: Border.all(
                                        color: filled
                                            ? BioColors.primary
                                            : BioColors.textSecondaryDark
                                                .withValues(alpha: 0.6),
                                        width: 1.6,
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      String.fromCharCode(65 + optIdx),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13,
                                        color: filled
                                            ? Colors.black
                                            : BioColors.textSecondaryDark,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 10),
          child: Row(
            children: [
              Text(
                '${_answers.length}/${widget.questions.length} filled',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: _confirmSubmit,
                icon: const Icon(Icons.check_circle_rounded, size: 18),
                label: const Text('Submit OMR'),
                style: FilledButton.styleFrom(
                  backgroundColor: BioColors.primary,
                  foregroundColor: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScorecard(BuildContext context) {
    int correct = 0;
    int incorrect = 0;
    int unattempted = 0;
    for (int i = 0; i < widget.questions.length; i++) {
      final pick = _answers[i];
      if (pick == null) {
        unattempted++;
      } else if (pick == widget.questions[i].correctIndex) {
        correct++;
      } else {
        incorrect++;
      }
    }
    final total = widget.questions.length;
    final marks = correct * 4 - incorrect;
    final maxMarks = total * 4;
    final acc = (correct + incorrect) == 0
        ? 0.0
        : (correct / (correct + incorrect)) * 100.0;

    return Scaffold(
      appBar: AppBar(title: const Text('OMR Scorecard')),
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
                      fontWeight: FontWeight.w800,
                      color: BioColors.primary,
                    ),
                  ),
                  const Text('Marks (+4 Correct / −1 Incorrect)'),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 14,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      _Metric('Total', '$total', Colors.white),
                      _Metric('Attempted', '${correct + incorrect}', BioColors.chemistry),
                      _Metric('Correct', '$correct', BioColors.success),
                      _Metric('Incorrect', '$incorrect', BioColors.error),
                      _Metric('Skipped', '$unattempted', BioColors.textSecondaryDark),
                      _Metric('Accuracy', '${acc.round()}%', BioColors.primary),
                      _Metric('Time', _fmt(_elapsed), BioColors.physics),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            style: FilledButton.styleFrom(
              backgroundColor: BioColors.primary,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text('Done'),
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
