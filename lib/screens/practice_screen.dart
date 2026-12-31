import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'exam_booster_screen.dart';

class PracticeScreen extends StatelessWidget {
  final AppState appState;

  const PracticeScreen({super.key, required this.appState});

  void _startTest(
    BuildContext context, {
    required String title,
    required List<BioQuestion> questions,
    required bool timed,
  }) {
    final mcqs = questions
        .where((q) => q.type == QuestionType.mcq && q.options.isNotEmpty)
        .toList();
    if (mcqs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No MCQ questions available here.')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _TestRunnerScreen(
          title: title,
          questions: mcqs,
          timedSeconds: timed ? mcqs.length * 45 : null,
          appState: appState,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allMcqs = allBiologyQuestions
        .where((q) => q.type == QuestionType.mcq && q.options.isNotEmpty)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Practice & Tests')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          // Full Mock Test Hero
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [BioColors.accentBlue, Color(0xFF1D4ED8)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'FULL SYLLABUS MOCK TEST',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Class 10 Biology Grand Quiz (${allMcqs.length} MCQs)',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Timed examination mode with instant score, accuracy, weak topics & explanations.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () {
                    final shuffled = List<BioQuestion>.from(allMcqs)..shuffle();
                    _startTest(
                      context,
                      title: 'Full Syllabus Mock Test',
                      questions: shuffled,
                      timed: true,
                    );
                  },
                  icon: const Icon(Icons.timer_rounded),
                  label: const Text('Start Timed Mock'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF1D4ED8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Exam Booster banner
          Card(
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: BioColors.accentAmber.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.bolt_rounded,
                    color: BioColors.accentAmber),
              ),
              title: const Text('Exam Booster',
                  style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text(
                  'Key differences, diagrams, 1-page revision & practice Qs'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ExamBoosterScreen(appState: appState),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          Text(
            'Chapter-Wise Tests',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 17),
          ),
          const SizedBox(height: 10),
          ...allBiologyChapters.map((ch) {
            final mcqs = ch.allQuestions
                .where((q) => q.type == QuestionType.mcq && q.options.isNotEmpty)
                .toList();
            final color = Color(ch.accentColorValue);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: color.withValues(alpha: 0.14),
                    child: Text(
                      '${ch.ncertNumber}',
                      style: TextStyle(color: color, fontWeight: FontWeight.w800),
                    ),
                  ),
                  title: Text(ch.title,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${mcqs.length} MCQs · Timed or untimed'),
                  trailing: FilledButton.tonal(
                    onPressed: () => _startTest(
                      context,
                      title: 'Ch ${ch.ncertNumber}: ${ch.title}',
                      questions: mcqs,
                      timed: true,
                    ),
                    child: const Text('Start'),
                  ),
                ),
              ),
            );
          }),

          if (appState.testResults.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Recent Results',
              style:
                  Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 17),
            ),
            const SizedBox(height: 10),
            ...appState.testResults.take(5).map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.assessment_rounded,
                        color: r.accuracy >= 70
                            ? BioColors.primary
                            : BioColors.accentAmber,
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
                              ? BioColors.primary
                              : BioColors.accentAmber,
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

class _TestRunnerScreen extends StatefulWidget {
  final String title;
  final List<BioQuestion> questions;
  final int? timedSeconds;
  final AppState appState;

  const _TestRunnerScreen({
    required this.title,
    required this.questions,
    this.timedSeconds,
    required this.appState,
  });

  @override
  State<_TestRunnerScreen> createState() => _TestRunnerScreenState();
}

class _TestRunnerScreenState extends State<_TestRunnerScreen> {
  final Map<String, int> _answers = {};
  Timer? _timer;
  int _elapsed = 0;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _submitted) return;
      setState(() => _elapsed++);
      if (widget.timedSeconds != null && _elapsed >= widget.timedSeconds!) {
        _submit();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _submit() {
    if (_submitted) return;
    _timer?.cancel();
    int correct = 0;
    final weakTopics = <String>{};
    for (final q in widget.questions) {
      final chosen = _answers[q.id];
      final isRight = chosen == q.correctIndex;
      if (isRight) {
        correct++;
      } else {
        weakTopics.add(q.topicId);
      }
      widget.appState.recordQuestionAttempt(
        questionId: q.id,
        isCorrect: isRight,
      );
    }
    final result = TestResult(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: widget.title,
      totalQuestions: widget.questions.length,
      correct: correct,
      incorrect: widget.questions.length - correct,
      secondsTaken: _elapsed,
      completedAt: DateTime.now(),
      weakTopicIds: weakTopics.toList(),
    );
    widget.appState.saveTestResult(result);
    setState(() => _submitted = true);
  }

  String _fmt(int s) {
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final r = (s % 60).toString().padLeft(2, '0');
    return '$m:$r';
  }

  @override
  Widget build(BuildContext context) {
    final remaining = widget.timedSeconds != null
        ? (widget.timedSeconds! - _elapsed).clamp(0, widget.timedSeconds!)
        : null;

    if (_submitted) {
      final correct = widget.questions
          .where((q) => _answers[q.id] == q.correctIndex)
          .length;
      final total = widget.questions.length;
      final acc = total == 0 ? 0.0 : (correct / total) * 100;
      final weakTopics = widget.questions
          .where((q) => _answers[q.id] != q.correctIndex)
          .map((q) => findTopicById(q.topicId)?.title ?? '')
          .where((s) => s.isNotEmpty)
          .toSet()
          .toList();

      return Scaffold(
        appBar: AppBar(title: const Text('Test Report')),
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
                        fontSize: 44,
                        fontWeight: FontWeight.w800,
                        color: acc >= 70
                            ? BioColors.primary
                            : BioColors.accentAmber,
                      ),
                    ),
                    Text('$correct / $total Correct · Time: ${_fmt(_elapsed)}'),
                    const SizedBox(height: 8),
                    Text(
                      'Incorrect: ${total - correct}',
                      style: const TextStyle(color: BioColors.accentCoral),
                    ),
                  ],
                ),
              ),
            ),
            if (weakTopics.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Weak Topics to Revise',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: weakTopics
                    .map((t) => Chip(
                          label: Text(t),
                          backgroundColor:
                              BioColors.accentAmber.withValues(alpha: 0.14),
                          labelStyle:
                              const TextStyle(color: BioColors.accentAmber),
                        ))
                    .toList(),
              ),
            ],
            const SizedBox(height: 18),
            Text('Answer Explanations',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ...widget.questions.asMap().entries.map((entry) {
              final q = entry.value;
              final ok = _answers[q.id] == q.correctIndex;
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
                              ok
                                  ? Icons.check_circle_rounded
                                  : Icons.cancel_rounded,
                              color: ok
                                  ? BioColors.primary
                                  : BioColors.accentCoral,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Q${entry.key + 1}. ${q.prompt}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Correct: ${q.answer}',
                          style: const TextStyle(
                            color: BioColors.primary,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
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
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              style: FilledButton.styleFrom(
                backgroundColor: BioColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Done'),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontSize: 16)),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: BioColors.primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  remaining != null ? _fmt(remaining) : _fmt(_elapsed),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: BioColors.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
        children: widget.questions.asMap().entries.map((entry) {
          final i = entry.key;
          final q = entry.value;
          final chosen = _answers[q.id];
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Q${i + 1}. ${q.prompt}',
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 15),
                    ),
                    const SizedBox(height: 10),
                    ...q.options.asMap().entries.map((opt) {
                      final selected = chosen == opt.key;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => setState(() => _answers[q.id] = opt.key),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 11),
                            decoration: BoxDecoration(
                              color: selected
                                  ? BioColors.primary.withValues(alpha: 0.12)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: selected
                                    ? BioColors.primary
                                    : Theme.of(context).dividerColor,
                                width: selected ? 1.6 : 1.0,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  selected
                                      ? Icons.radio_button_checked_rounded
                                      : Icons.radio_button_off_rounded,
                                  size: 20,
                                  color: selected ? BioColors.primary : null,
                                ),
                                const SizedBox(width: 10),
                                Expanded(child: Text(opt.value)),
                              ],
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
        }).toList(),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: _submit,
            icon: const Icon(Icons.check_circle_rounded),
            label: Text(
                'Submit Test (${_answers.length}/${widget.questions.length} answered)'),
            style: FilledButton.styleFrom(
              backgroundColor: BioColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
      ),
    );
  }
}
