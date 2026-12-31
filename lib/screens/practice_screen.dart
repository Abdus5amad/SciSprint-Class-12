import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/mock_test_repository.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_selector.dart';
import 'exam_booster_screen.dart';
import 'profile_screen.dart';

class PracticeScreen extends StatefulWidget {
  final AppState appState;

  const PracticeScreen({super.key, required this.appState});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  final Map<BioSubject, Future<List<MockTestMeta>>> _futures = {};

  Future<List<MockTestMeta>> _getTests(BioSubject subject) {
    return _futures.putIfAbsent(
      subject,
      () => MockTestRepository.instance.getMockTests(subject),
    );
  }

  void _launchMock(MockTestMeta meta) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MockExamScreen(
          title: meta.title,
          mockTestId: meta.id,
          subject: meta.subject,
          questions: meta.questions,
          durationSeconds: meta.durationMinutes * 60,
          appState: widget.appState,
        ),
      ),
    );
  }

  Future<void> _launchFullPcb() async {
    final full = await MockTestRepository.instance.buildFullPcbMockTest();
    if (!mounted) return;
    _launchMock(full);
  }

  @override
  Widget build(BuildContext context) {
    final subject = widget.appState.activeSubject;
    final chapters = chaptersForSubject(subject);
    final completedMocks = widget.appState.completedMockTestIds;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Practice & Tests'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Chip(
              label: Text('${completedMocks.length}/60 done',
                  style: const TextStyle(fontSize: 11.5)),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          // Full PCB Grand Mock Hero
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [BioColors.physics, Color(0xFF1E40AF)],
              ),
              boxShadow: [
                BoxShadow(
                  color: BioColors.physics.withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.20),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'FULL PCB GRAND MOCK EXAM',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '30 Questions · 30 Minutes',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '10 Biology · 10 Chemistry · 10 Physics with Question Palette, Mark for Review & full analysis.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.88),
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: _launchFullPcb,
                  icon: const Icon(Icons.timer_rounded, size: 18),
                  label: const Text('Start Full Mock'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF1E40AF),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Quick tools row
          Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    dense: true,
                    leading: const Icon(Icons.bolt_rounded,
                        color: BioColors.warning),
                    title: const Text('Exam Booster',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: const Text('Summaries & Q&A',
                        style: TextStyle(fontSize: 11.5)),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              ExamBoosterScreen(appState: widget.appState),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Card(
                  child: ListTile(
                    dense: true,
                    leading: const Icon(Icons.error_outline_rounded,
                        color: BioColors.error),
                    title: const Text('Mistake Book',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(
                      '${widget.appState.mistakeQuestionIds.length} to review',
                      style: const TextStyle(fontSize: 11.5),
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              ProfileScreen(appState: widget.appState),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          SubjectSelectorBar(
            selected: subject,
            onChanged: (s) {
              widget.appState.setActiveSubject(s);
              setState(() {});
            },
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Text(
                '${subject.label} Mock Tests (20)',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontSize: 17),
              ),
              const Spacer(),
              Text(
                '20 Qs each · Unique',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),

          FutureBuilder<List<MockTestMeta>>(
            future: _getTests(subject),
            builder: (context, snap) {
              if (snap.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (snap.hasError || !snap.hasData || snap.data!.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text('Could not load mock tests from offline bundle.'),
                  ),
                );
              }
              final tests = snap.data!;
              return Column(
                children: tests.map((meta) {
                  final done = completedMocks.contains(meta.id);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: done
                              ? BioColors.success
                              : subject.color.withValues(alpha: 0.14),
                          child: done
                              ? const Icon(Icons.check_rounded,
                                  color: Colors.white, size: 18)
                              : Text(
                                  '${meta.testNumber}',
                                  style: TextStyle(
                                    color: subject.color,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                        ),
                        title: Text(
                          meta.title,
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 14.5),
                        ),
                        subtitle: Text(
                          '${meta.focus} · ${meta.durationMinutes} min',
                          style: const TextStyle(fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: FilledButton.tonal(
                          onPressed: () => _launchMock(meta),
                          style: FilledButton.styleFrom(
                            backgroundColor:
                                subject.color.withValues(alpha: 0.14),
                            foregroundColor: subject.color,
                          ),
                          child: Text(done ? 'Retry' : 'Start'),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),

          const SizedBox(height: 18),
          Text(
            'Chapter-Wise Practice',
            style:
                Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 17),
          ),
          const SizedBox(height: 10),
          ...chapters.map((ch) {
            final mcqs = ch.allQuestions
                .where((q) => q.type == QuestionType.mcq && q.options.length == 4)
                .toList();
            if (mcqs.isEmpty) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  leading: Icon(subject.icon, color: subject.color),
                  title: Text('Ch ${ch.ncertNumber} · ${ch.title}',
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${mcqs.length} MCQs'),
                  trailing: TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => MockExamScreen(
                            title: ch.title,
                            subject: ch.subject,
                            questions: mcqs,
                            durationSeconds: mcqs.length * 60,
                            appState: widget.appState,
                          ),
                        ),
                      );
                    },
                    child: const Text('Practice'),
                  ),
                ),
              ),
            );
          }),

          if (widget.appState.testResults.isNotEmpty) ...[
            const SizedBox(height: 18),
            Text(
              'Recent Attempts',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontSize: 17),
            ),
            const SizedBox(height: 10),
            ...widget.appState.testResults.take(5).map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.assessment_rounded,
                        color: r.accuracy >= 70
                            ? BioColors.success
                            : BioColors.warning,
                      ),
                      title: Text(r.title,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(
                          '${r.correct}/${r.totalQuestions} correct · ${r.secondsTaken}s'),
                      trailing: Text(
                        '${r.accuracy.round()}%',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          color: r.accuracy >= 70
                              ? BioColors.success
                              : BioColors.warning,
                        ),
                      ),
                    ),
                  ),
                )),
          ],
        ],
      ),
    );
  }
}

class MockExamScreen extends StatefulWidget {
  final String title;
  final String? mockTestId;
  final BioSubject subject;
  final List<BioQuestion> questions;
  final int durationSeconds;
  final AppState appState;

  const MockExamScreen({
    super.key,
    required this.title,
    this.mockTestId,
    required this.subject,
    required this.questions,
    required this.durationSeconds,
    required this.appState,
  });

  @override
  State<MockExamScreen> createState() => _MockExamScreenState();
}

class _MockExamScreenState extends State<MockExamScreen> {
  final Map<int, int> _selected = {};
  final Set<int> _markedForReview = {};
  int _current = 0;
  int _elapsed = 0;
  bool _submitted = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _submitted) return;
      if (_elapsed + 1 >= widget.durationSeconds) {
        _finalizeSubmit();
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
    final answered = _selected.length;
    final total = widget.questions.length;
    final unanswered = total - answered;
    final marked = _markedForReview.length;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Submit Test?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Answered: $answered / $total'),
            Text('Unanswered: $unanswered'),
            Text('Marked for review: $marked'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Continue'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: BioColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Submit Now'),
          ),
        ],
      ),
    );
    if (ok == true) _finalizeSubmit();
  }

  void _finalizeSubmit() {
    if (_submitted) return;
    _timer?.cancel();
    int correct = 0;
    int incorrect = 0;
    int unattempted = 0;
    final weakTopics = <String>{};

    for (int i = 0; i < widget.questions.length; i++) {
      final q = widget.questions[i];
      final pick = _selected[i];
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

    final result = TestResult(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: widget.title,
      subjectCode: widget.subject.code,
      totalQuestions: widget.questions.length,
      correct: correct,
      incorrect: incorrect,
      unattempted: unattempted,
      secondsTaken: _elapsed,
      completedAt: DateTime.now(),
      weakTopicIds: weakTopics.toList(),
    );
    widget.appState.saveTestResult(result, mockTestId: widget.mockTestId);
    setState(() => _submitted = true);
  }

  void _openPalette() {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Question Palette',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: const [
                _LegendDot(BioColors.success, 'Answered'),
                _LegendDot(BioColors.reviewPurple, 'Review'),
                _LegendDot(Colors.grey, 'Unanswered'),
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
                itemBuilder: (_, i) {
                  final isCur = i == _current;
                  final isAns = _selected.containsKey(i);
                  final isRev = _markedForReview.contains(i);
                  Color bg = Colors.grey.withValues(alpha: 0.22);
                  Color fg = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
                  if (isRev) {
                    bg = BioColors.reviewPurple;
                    fg = Colors.white;
                  } else if (isAns) {
                    bg = BioColors.success;
                    fg = Colors.white;
                  }
                  return InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () {
                      setState(() => _current = i);
                      Navigator.of(ctx).pop();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(10),
                        border: isCur
                            ? Border.all(color: BioColors.physics, width: 2.5)
                            : null,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${i + 1}',
                        style: TextStyle(fontWeight: FontWeight.w800, color: fg),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_submitted) return _buildReport(context);

    final remaining = (widget.durationSeconds - _elapsed)
        .clamp(0, widget.durationSeconds);
    final q = widget.questions[_current];
    final chosen = _selected[_current];
    final isMarked = _markedForReview.contains(_current);
    final lowTime = remaining < 60;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontSize: 15.5)),
        actions: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(right: 6),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: (lowTime ? BioColors.error : BioColors.primary)
                    .withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _fmt(remaining),
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: lowTime ? BioColors.error : BioColors.primary,
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Question palette',
            onPressed: _openPalette,
            icon: const Icon(Icons.grid_view_rounded),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: LinearProgressIndicator(
            value: (_current + 1) / widget.questions.length,
            minHeight: 3,
            valueColor: AlwaysStoppedAnimation<Color>(widget.subject.color),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Chip(
                backgroundColor: widget.subject.color.withValues(alpha: 0.14),
                labelStyle: TextStyle(
                    color: widget.subject.color, fontWeight: FontWeight.w800),
                label: Text('Q${_current + 1} / ${widget.questions.length}'),
              ),
              const SizedBox(width: 8),
              Chip(
                label: Text(q.difficultyLabel),
                visualDensity: VisualDensity.compact,
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    if (!_markedForReview.add(_current)) {
                      _markedForReview.remove(_current);
                    }
                  });
                },
                icon: Icon(
                  isMarked ? Icons.flag_rounded : Icons.outlined_flag_rounded,
                  color: isMarked ? BioColors.reviewPurple : null,
                  size: 18,
                ),
                label: Text(
                  isMarked ? 'Marked' : 'Review',
                  style: TextStyle(
                      color: isMarked ? BioColors.reviewPurple : null),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                q.prompt,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 16.5,
                      height: 1.45,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...q.options.asMap().entries.map((entry) {
            final idx = entry.key;
            final text = entry.value;
            final selected = chosen == idx;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => setState(() => _selected[_current] = idx),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 14),
                  decoration: BoxDecoration(
                    color: selected
                        ? widget.subject.color.withValues(alpha: 0.14)
                        : Theme.of(context).cardTheme.color,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: selected
                          ? widget.subject.color
                          : Theme.of(context).dividerColor,
                      width: selected ? 1.8 : 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: selected
                            ? widget.subject.color
                            : Theme.of(context).dividerColor.withValues(alpha: 0.4),
                        child: Text(
                          String.fromCharCode(65 + idx),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: selected ? Colors.white : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          text,
                          style: const TextStyle(
                              fontSize: 14.5, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          if (chosen != null)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => setState(() => _selected.remove(_current)),
                child: const Text('Clear Selection'),
              ),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              OutlinedButton.icon(
                onPressed: _current == 0
                    ? null
                    : () => setState(() => _current--),
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text('Prev'),
              ),
              const Spacer(),
              TextButton(
                onPressed: _confirmSubmit,
                child: const Text('Submit',
                    style: TextStyle(
                        color: BioColors.error, fontWeight: FontWeight.w800)),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: _current + 1 < widget.questions.length
                    ? () => setState(() => _current++)
                    : _confirmSubmit,
                icon: Icon(
                  _current + 1 < widget.questions.length
                      ? Icons.arrow_forward_rounded
                      : Icons.check_circle_rounded,
                  size: 18,
                ),
                label: Text(_current + 1 < widget.questions.length
                    ? 'Next'
                    : 'Finish'),
                style: FilledButton.styleFrom(
                  backgroundColor: widget.subject.color,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReport(BuildContext context) {
    int correct = 0;
    int incorrect = 0;
    int unattempted = 0;
    for (int i = 0; i < widget.questions.length; i++) {
      final pick = _selected[i];
      if (pick == null) {
        unattempted++;
      } else if (pick == widget.questions[i].correctIndex) {
        correct++;
      } else {
        incorrect++;
      }
    }
    final total = widget.questions.length;
    final acc = total == 0 ? 0.0 : (correct / total) * 100.0;

    return Scaffold(
      appBar: AppBar(title: const Text('Performance Analysis')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    '${acc.round()}%',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color:
                          acc >= 70 ? BioColors.success : BioColors.warning,
                    ),
                  ),
                  Text(
                    '$correct / $total Correct · Time ${_fmt(_elapsed)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatChip('Correct', '$correct', BioColors.success),
                      _StatChip('Incorrect', '$incorrect', BioColors.error),
                      _StatChip('Skipped', '$unattempted', Colors.grey),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text('Detailed Answer Review',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          ...widget.questions.asMap().entries.map((e) {
            final i = e.key;
            final q = e.value;
            final pick = _selected[i];
            final ok = pick == q.correctIndex;
            final skipped = pick == null;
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
                            skipped
                                ? Icons.remove_circle_outline_rounded
                                : (ok
                                    ? Icons.check_circle_rounded
                                    : Icons.cancel_rounded),
                            color: skipped
                                ? Colors.grey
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
                        'Correct: ${q.answer}',
                        style: const TextStyle(
                          color: BioColors.success,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      if (!skipped && !ok)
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
          const SizedBox(height: 10),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            style: FilledButton.styleFrom(
              backgroundColor: BioColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text('Back to Practice'),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot(this.color, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _StatChip(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: TextStyle(
                fontSize: 19, fontWeight: FontWeight.w800, color: color)),
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
