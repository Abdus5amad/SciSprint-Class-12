import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/mock_test_repository.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/progress_widgets.dart';
import 'exam_booster_screen.dart';
import 'exam_tools_screen.dart';
import 'flashcards_screen.dart';
import 'handwritten_notes_screen.dart';
import 'omr_exam_screen.dart';
import 'practice_screen.dart';
import 'topic_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final AppState appState;
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({
    super.key,
    required this.appState,
    required this.onNavigateTab,
  });

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 17) return 'Good afternoon';
    return 'Good evening';
  }

  Future<void> _openFullPcbMock(BuildContext context) async {
    final meta = await MockTestRepository.instance.buildFullPcbMockTest();
    if (!context.mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MockExamScreen(
          title: 'Full PCB Mock Test',
          mockTestId: meta.id,
          subject: BioSubject.biology,
          questions: meta.questions.take(20).toList(),
          durationSeconds: 20 * 60,
          appState: appState,
        ),
      ),
    );
  }

  void _openDailyTenCards(BuildContext context) {
    final cards = List<BioFlashcard>.from(allBiologyFlashcards)
      ..shuffle(math.Random(DateTime.now().day + DateTime.now().month * 31));
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FlashcardPlayerScreen(
          title: 'Daily 10 Cards',
          cards: cards.take(10).toList(),
          appState: appState,
        ),
      ),
    );
  }

  Future<void> _openDailyRevisionTest(BuildContext context) async {
    final b = await MockTestRepository.instance.loadQuestions(BioSubject.biology);
    final c = await MockTestRepository.instance.loadQuestions(BioSubject.chemistry);
    final p = await MockTestRepository.instance.loadQuestions(BioSubject.physics);
    final qs = <BioQuestion>[
      ...b.take(4),
      ...c.take(3),
      ...p.take(3),
    ]..shuffle();
    if (!context.mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MockExamScreen(
          title: 'Daily Revision Test',
          subject: BioSubject.biology,
          questions: qs,
          durationSeconds: 10 * 60,
          appState: appState,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allTopics = allBiologyTopics;
    final doneTopics = appState.completedTopicIds.length;
    final overallProgress =
        allTopics.isEmpty ? 0.0 : doneTopics / allTopics.length;
    final goalProgress = (appState.studyMinutesToday /
            (appState.studyGoalMinutes == 0 ? 1 : appState.studyGoalMinutes))
        .clamp(0.0, 1.0);

    final continueTopic = appState.recentTopicIds.isNotEmpty
        ? (findTopicById(appState.recentTopicIds.first) ?? allTopics.first)
        : allTopics.first;
    final continueChapter = findChapterById(continueTopic.chapterId);

    final recentTopics = appState.recentTopicIds
        .map(findTopicById)
        .whereType<BioTopic>()
        .take(5)
        .toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 26),
          children: [
            // 1. Header
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_greeting()}, ${appState.studentName}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: 21,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Class 12 PCB · BioSprint 12',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 12.5,
                            ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Settings',
                  onPressed: () => onNavigateTab(4),
                  style: IconButton.styleFrom(
                    backgroundColor: Theme.of(context).cardTheme.color,
                    side: BorderSide(color: Theme.of(context).dividerColor),
                  ),
                  icon: const Icon(Icons.settings_rounded, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 2. Three compact Subject cards
            Row(
              children: BioSubject.values.map((subj) {
                final chs = chaptersForSubject(subj);
                final doneCh = chs
                    .where((c) =>
                        c.topics.isNotEmpty &&
                        c.topics.every(
                            (t) => appState.completedTopicIds.contains(t.id)))
                    .length;
                final subjTopics = topicsForSubject(subj);
                final doneT = subjTopics
                    .where((t) => appState.completedTopicIds.contains(t.id))
                    .length;
                final pct = subjTopics.isEmpty
                    ? 0
                    : ((doneT / subjTopics.length) * 100).round();
                final i = BioSubject.values.indexOf(subj);

                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: i == 0 ? 0 : 4.5,
                      right: i == 2 ? 0 : 4.5,
                    ),
                    child: Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () {
                          appState.setActiveSubject(subj);
                          onNavigateTab(1);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  color: subj.color.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(subj.icon,
                                    color: subj.color, size: 18),
                              ),
                              const SizedBox(height: 9),
                              Text(
                                subj.label,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                '$doneCh/${chs.length} ch',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontSize: 11),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: LinearProgressIndicator(
                                        value: pct / 100.0,
                                        minHeight: 4,
                                        backgroundColor:
                                            subj.color.withValues(alpha: 0.16),
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                subj.color),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    '$pct%',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                      color: subj.color,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),

            // 3. Full PCB Mock Test prominent horizontal card
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => _openFullPcbMock(context),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: BioColors.primary.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: const Icon(Icons.assignment_rounded,
                            color: BioColors.primary, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Full PCB Mock Test',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14.5,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Biology + Chemistry + Physics · 20 mixed MCQs · 20 min',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontSize: 11.5),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded,
                          size: 16, color: BioColors.primary),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // 4. Continue Learning large emerald-dark gradient card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF144B34),
                    Color(0xFF0A241A),
                  ],
                ),
                border: Border.all(
                  color: BioColors.primary.withValues(alpha: 0.42),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'CONTINUE LEARNING',
                        style: TextStyle(
                          color: BioColors.primary,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: BioColors.warning.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.local_fire_department_rounded,
                                size: 13, color: BioColors.warning),
                            const SizedBox(width: 3),
                            Text(
                              '${appState.streakDays}d streak',
                              style: const TextStyle(
                                color: BioColors.warning,
                                fontWeight: FontWeight.w800,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    continueChapter?.title ?? continueTopic.subject.label,
                    style: const TextStyle(
                      color: Color(0xFFA7F3D0),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    continueTopic.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${continueTopic.estimatedMinutes} min read · ${continueTopic.questions.length} questions available',
                    style: const TextStyle(
                      color: BioColors.textSecondaryDark,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => TopicDetailScreen(
                            topic: continueTopic,
                            appState: appState,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.play_arrow_rounded, size: 18),
                    label: const Text('Resume Topic'),
                    style: FilledButton.styleFrom(
                      backgroundColor: BioColors.primary,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // 5. Progress Section (2 compact circular cards)
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          BioProgressRing(
                            progress: goalProgress,
                            size: 48,
                            strokeWidth: 5,
                            color: BioColors.chemistry,
                            child: Text(
                              '${(goalProgress * 100).round()}%',
                              style: const TextStyle(
                                  fontSize: 10.5, fontWeight: FontWeight.w800),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Daily Goal',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13)),
                                Text(
                                  '${appState.studyMinutesToday}/${appState.studyGoalMinutes} min',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(fontSize: 11.5),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          BioProgressRing(
                            progress: overallProgress,
                            size: 48,
                            strokeWidth: 5,
                            color: BioColors.primary,
                            child: Text(
                              '${(overallProgress * 100).round()}%',
                              style: const TextStyle(
                                  fontSize: 10.5, fontWeight: FontWeight.w800),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Syllabus',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13)),
                                Text(
                                  '$doneTopics/${allTopics.length} topics',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(fontSize: 11.5),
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
            const SizedBox(height: 18),

            // 6. Quick Access (2x2 grid)
            const _Heading('Quick Access'),
            Row(
              children: [
                Expanded(
                  child: _ToolCard(
                    icon: Icons.bolt_rounded,
                    title: 'Exam Booster',
                    sub: 'Quick revision',
                    color: BioColors.warning,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ExamBoosterScreen(appState: appState),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ToolCard(
                    icon: Icons.style_rounded,
                    title: 'Daily 10 Cards',
                    sub: '${appState.masteredFlashcardCount} mastered',
                    color: BioColors.primary,
                    onTap: () => _openDailyTenCards(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _ToolCard(
                    icon: Icons.draw_rounded,
                    title: 'Handwritten Notes',
                    sub: 'Notebook reader',
                    color: BioColors.chemistry,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            HandwrittenNotesScreen(appState: appState),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ToolCard(
                    icon: Icons.radio_button_checked_rounded,
                    title: 'OMR Practice',
                    sub: '${appState.omrResults.length} attempts',
                    color: BioColors.physics,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => OmrHubScreen(appState: appState),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // 7. Exam Prep Tools (2x3 grid)
            const _Heading('Exam Prep Tools'),
            Row(
              children: [
                Expanded(
                  child: _ToolCard(
                    icon: Icons.history_edu_rounded,
                    title: 'PYQ & Exam Bank',
                    sub: 'Board practice',
                    color: BioColors.primary,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PyqBankScreen()),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ToolCard(
                    icon: Icons.functions_rounded,
                    title: 'Formula Bank',
                    sub: 'PCB equations',
                    color: BioColors.chemistry,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const FormulaBankScreen()),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _ToolCard(
                    icon: Icons.biotech_rounded,
                    title: 'Diagram Lab',
                    sub: '15 zoomable',
                    color: BioColors.primary,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const DiagramLabScreen()),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ToolCard(
                    icon: Icons.psychology_rounded,
                    title: 'Memory Tricks',
                    sub: 'Mnemonics',
                    color: BioColors.physics,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const MemoryTricksScreen()),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _ToolCard(
                    icon: Icons.menu_book_rounded,
                    title: 'Definitions',
                    sub: 'A–Z glossary',
                    color: BioColors.chemistry,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const DefinitionsScreen()),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ToolCard(
                    icon: Icons.quiz_rounded,
                    title: 'Practice & Mocks',
                    sub: '60 unique tests',
                    color: BioColors.physics,
                    onTap: () => onNavigateTab(3),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // 8. Recently Studied (ONCE on Home!)
            if (recentTopics.isNotEmpty) ...[
              const _Heading('Recently Studied'),
              SizedBox(
                height: 82,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: recentTopics.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (_, i) {
                    final t = recentTopics[i];
                    return SizedBox(
                      width: 210,
                      child: Card(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => TopicDetailScreen(
                                topic: t,
                                appState: appState,
                              ),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  t.subject.label.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: t.subject.color,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  t.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],

            // 9. Daily Revision Test card
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: BioColors.primary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.replay_circle_filled_rounded,
                      color: BioColors.primary, size: 22),
                ),
                title: const Text(
                  'Daily Revision Test',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                subtitle: Text(
                  'Accuracy ${appState.overallAccuracy.round()}% · ${appState.totalAttempted} Qs attempted · ${appState.mistakeQuestionIds.length} mistakes',
                  style: const TextStyle(fontSize: 11.8),
                ),
                trailing: FilledButton(
                  onPressed: () => _openDailyRevisionTest(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: BioColors.primary,
                    foregroundColor: Colors.black,
                    minimumSize: const Size(64, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  child: const Text('Start'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  final String text;
  const _Heading(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 16.5),
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String sub;
  final Color color;
  final VoidCallback onTap;

  const _ToolCard({
    required this.icon,
    required this.title,
    required this.sub,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: color, size: 19),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      sub,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
