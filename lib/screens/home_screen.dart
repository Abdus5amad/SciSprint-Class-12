import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/bio_logo.dart';
import '../widgets/progress_widgets.dart';
import 'exam_booster_screen.dart';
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

  int _completedChaptersCount() {
    int count = 0;
    for (final ch in allPcbChapters) {
      if (ch.topics.isNotEmpty &&
          ch.topics.every((t) => appState.completedTopicIds.contains(t.id))) {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final allTopics = allBiologyTopics;
    final doneTopics = appState.completedTopicIds.length;
    final doneChapters = _completedChaptersCount();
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
        .take(4)
        .toList();

    final dailyQ = getDailyPracticeQuestion();
    final dailyChoice = appState.isDailyQuestionAnsweredToday
        ? appState.dailyQChoice
        : null;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            // Premium Header
            Row(
              children: [
                const BioLogo(size: 46),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_greeting()}, ${appState.studentName}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: 19,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 1),
                      Text(
                        'BioSprint 12 · Understand Biology. Remember Faster.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 11.5,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: BioColors.warning.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.local_fire_department_rounded,
                          size: 16, color: BioColors.warning),
                      const SizedBox(width: 3),
                      Text(
                        '${appState.streakDays}d',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 12.5,
                          color: BioColors.warning,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Overall Progress + Daily Goal Hero Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? const [Color(0xFF136F4A), Color(0xFF0B4E46)]
                      : const [BioColors.primary, BioColors.secondary],
                ),
                boxShadow: [
                  BoxShadow(
                    color: BioColors.primary.withValues(alpha: 0.28),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.20),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'CLASS 12 PCB SYLLABUS',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.7,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '${(overallProgress * 100).round()}% Mastered',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$doneChapters/${allPcbChapters.length} chapters · $doneTopics/${allTopics.length} topics done',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.88),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      BioProgressRing(
                        progress: goalProgress,
                        size: 74,
                        strokeWidth: 7,
                        color: Colors.white,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${appState.studyMinutesToday}m',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              '/${appState.studyGoalMinutes}m',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: overallProgress,
                      minHeight: 7,
                      backgroundColor: Colors.white.withValues(alpha: 0.22),
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Continue: ${continueTopic.title}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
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
                        label: const Text('Resume'),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: BioColors.primaryDark,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Subjects Row (Biology, Chemistry, Physics)
            Row(
              children: [
                Text(
                  'Subjects',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontSize: 17.5),
                ),
                const Spacer(),
                Text(
                  'Tap to open notes',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: BioSubject.values.map((subj) {
                final subjTopics = topicsForSubject(subj);
                final subjDone = subjTopics
                    .where((t) => appState.completedTopicIds.contains(t.id))
                    .length;
                final prog =
                    subjTopics.isEmpty ? 0.0 : subjDone / subjTopics.length;
                final idx = BioSubject.values.indexOf(subj);
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: idx == 0 ? 0 : 5,
                      right: idx == 2 ? 0 : 5,
                    ),
                    child: Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          appState.setActiveSubject(subj);
                          onNavigateTab(1);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(13),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: subj.color.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(subj.icon,
                                    color: subj.color, size: 22),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                subj.label,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '$subjDone/${subjTopics.length} done',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontSize: 11.5),
                              ),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: prog,
                                  minHeight: 5,
                                  backgroundColor:
                                      subj.color.withValues(alpha: 0.14),
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      subj.color),
                                ),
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
            const SizedBox(height: 18),

            // Quick Actions
            Row(
              children: [
                Expanded(
                  child: _ActionPill(
                    icon: Icons.quiz_rounded,
                    label: '60 Mock Tests',
                    sub: '1,200 unique Qs',
                    color: BioColors.physics,
                    onTap: () => onNavigateTab(3),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ActionPill(
                    icon: Icons.style_rounded,
                    label: 'Flashcards',
                    sub: '${appState.masteredFlashcardCount} mastered',
                    color: BioColors.chemistry,
                    onTap: () => onNavigateTab(2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _ActionPill(
                    icon: Icons.menu_book_rounded,
                    label: 'Quick Notes',
                    sub: '${allPcbChapters.length} chapters',
                    color: BioColors.biology,
                    onTap: () => onNavigateTab(1),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ActionPill(
                    icon: Icons.bolt_rounded,
                    label: 'Exam Booster',
                    sub: 'Tables & summaries',
                    color: BioColors.warning,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              ExamBoosterScreen(appState: appState),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Interactive Daily Practice Question
            Row(
              children: [
                const Icon(Icons.auto_awesome_rounded,
                    size: 18, color: BioColors.primary),
                const SizedBox(width: 6),
                Text(
                  'Daily Practice Question',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontSize: 17),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Chip(
                      label: Text(dailyQ.subject.label),
                      visualDensity: VisualDensity.compact,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      dailyQ.prompt,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...dailyQ.options.asMap().entries.map((entry) {
                      final i = entry.key;
                      final opt = entry.value;
                      final answered = dailyChoice != null;
                      final isPicked = dailyChoice == i;
                      final isRight = i == dailyQ.correctIndex;

                      Color border = Theme.of(context).dividerColor;
                      Color bg = Colors.transparent;
                      if (answered && isRight) {
                        border = BioColors.success;
                        bg = BioColors.success.withValues(alpha: 0.12);
                      } else if (answered && isPicked && !isRight) {
                        border = BioColors.error;
                        bg = BioColors.error.withValues(alpha: 0.10);
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: answered
                              ? null
                              : () {
                                  appState.answerDailyQuestion(
                                    questionId: dailyQ.id,
                                    selectedIndex: i,
                                    isCorrect: isRight,
                                  );
                                },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: bg,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: border, width: 1.2),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  '${String.fromCharCode(65 + i)}. ',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w800),
                                ),
                                Expanded(child: Text(opt)),
                                if (answered && isRight)
                                  const Icon(Icons.check_circle_rounded,
                                      size: 18, color: BioColors.success)
                                else if (answered && isPicked && !isRight)
                                  const Icon(Icons.cancel_rounded,
                                      size: 18, color: BioColors.error),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    if (dailyChoice != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        dailyQ.explanation,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 12.5,
                              color: BioColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Study Statistics
            Text(
              'Study Statistics',
              style:
                  Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 17),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: StatMiniCard(
                    icon: Icons.track_changes_rounded,
                    label: 'Accuracy',
                    value: '${appState.overallAccuracy.round()}%',
                    color: BioColors.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatMiniCard(
                    icon: Icons.assignment_turned_in_rounded,
                    label: 'Tests Taken',
                    value: '${appState.testResults.length}',
                    color: BioColors.physics,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatMiniCard(
                    icon: Icons.schedule_rounded,
                    label: 'Study Time',
                    value: '${appState.totalStudyMinutes}m',
                    color: BioColors.chemistry,
                  ),
                ),
              ],
            ),

            // Recently Opened Notes
            if (recentTopics.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                'Recently Opened Notes',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 10),
              ...recentTopics.map((t) {
                final ch = findChapterById(t.chapterId);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            t.subject.color.withValues(alpha: 0.14),
                        child: Icon(t.subject.icon,
                            size: 18, color: t.subject.color),
                      ),
                      title: Text(
                        t.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                      subtitle: Text(ch?.title ?? t.subject.label,
                          style: const TextStyle(fontSize: 12)),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => TopicDetailScreen(
                              topic: t,
                              appState: appState,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              }),
            ] else if (continueChapter != null) ...[
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: Icon(Icons.tips_and_updates_rounded,
                      color: BioColors.primary),
                  title: const Text('Start your first chapter today!'),
                  subtitle: Text(
                      'Open ${continueChapter.title} in Notes to begin tracking progress.'),
                  onTap: () => onNavigateTab(1),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sub;
  final Color color;
  final VoidCallback onTap;

  const _ActionPill({
    required this.icon,
    required this.label,
    required this.sub,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      sub,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontSize: 11.5),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
