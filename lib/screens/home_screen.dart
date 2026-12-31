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

  @override
  Widget build(BuildContext context) {
    final topics = allBiologyTopics;
    final totalTopics = topics.length;
    final doneTopics = appState.completedTopicIds.length;
    final overallProgress =
        totalTopics == 0 ? 0.0 : doneTopics / totalTopics;
    final goalProgress = (appState.studyMinutesToday /
            (appState.studyGoalMinutes == 0 ? 1 : appState.studyGoalMinutes))
        .clamp(0.0, 1.0);

    final continueTopic = appState.recentTopicIds.isNotEmpty
        ? (findTopicById(appState.recentTopicIds.first) ?? topics.first)
        : topics.first;

    final recentTopics = appState.recentTopicIds
        .map(findTopicById)
        .whereType<BioTopic>()
        .take(4)
        .toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            // Header
            Row(
              children: [
                const BioLogo(size: 44),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_greeting()}, ${appState.studentName}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 19,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Class 10 Biology · NCERT Quick Notes',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 12.5,
                            ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Toggle theme',
                  onPressed: () =>
                      appState.setDarkMode(!appState.isDarkMode),
                  icon: Icon(
                    appState.isDarkMode
                        ? Icons.light_mode_rounded
                        : Icons.dark_mode_rounded,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Continue Learning Hero Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [BioColors.primary, BioColors.primaryDark],
                ),
                boxShadow: [
                  BoxShadow(
                    color: BioColors.primary.withValues(alpha: 0.28),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'CONTINUE LEARNING',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.offline_pin_rounded,
                          color: Colors.white70, size: 18),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    continueTopic.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Ch ${findChapterById(continueTopic.chapterId)?.ncertNumber ?? ''} · ${continueTopic.estimatedMinutes} min read · ${continueTopic.questions.length} questions',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: overallProgress,
                            minHeight: 7,
                            backgroundColor:
                                Colors.white.withValues(alpha: 0.25),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${(overallProgress * 100).round()}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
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
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Resume Topic'),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: BioColors.primaryDark,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 10),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Stats row: Streak, Daily Goal, Overall
            Row(
              children: [
                Expanded(
                  child: StatMiniCard(
                    icon: Icons.local_fire_department_rounded,
                    label: 'Streak',
                    value: '${appState.streakDays}d',
                    color: BioColors.accentAmber,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatMiniCard(
                    icon: Icons.timer_rounded,
                    label: 'Goal ${appState.studyGoalMinutes}m',
                    value: '${(goalProgress * 100).round()}%',
                    color: BioColors.accentBlue,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatMiniCard(
                    icon: Icons.check_circle_rounded,
                    label: 'Topics Done',
                    value: '$doneTopics/$totalTopics',
                    color: BioColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Quick Actions Grid
            Row(
              children: [
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.menu_book_rounded,
                    title: 'Quick Notes',
                    subtitle: '5 chapters',
                    color: BioColors.primary,
                    onTap: () => onNavigateTab(1),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.style_rounded,
                    title: 'Flashcards',
                    subtitle: '${allBiologyFlashcards.length} cards',
                    color: BioColors.accentPurple,
                    onTap: () => onNavigateTab(2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.quiz_rounded,
                    title: 'Practice Tests',
                    subtitle: 'Timed & chapter',
                    color: BioColors.accentBlue,
                    onTap: () => onNavigateTab(3),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.bolt_rounded,
                    title: 'Exam Booster',
                    subtitle: 'Differences & Qs',
                    color: BioColors.accentAmber,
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
            const SizedBox(height: 22),

            // Chapter Progress
            Text(
              'Chapter Progress',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 17,
                  ),
            ),
            const SizedBox(height: 10),
            ...allBiologyChapters.map((ch) {
              final chDone = ch.topics
                  .where((t) => appState.completedTopicIds.contains(t.id))
                  .length;
              final chProg =
                  ch.topics.isEmpty ? 0.0 : chDone / ch.topics.length;
              final color = Color(ch.accentColorValue);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => onNavigateTab(1),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          BioProgressRing(
                            progress: chProg,
                            size: 46,
                            strokeWidth: 4.5,
                            color: color,
                            child: Text(
                              'Ch${ch.ncertNumber}',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: color,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ch.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontSize: 15),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '$chDone of ${ch.topics.length} topics completed',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),

            if (recentTopics.isNotEmpty) ...[
              const SizedBox(height: 14),
              Text(
                'Recently Studied',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 17,
                    ),
              ),
              const SizedBox(height: 10),
              ...recentTopics.map((t) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        leading: const Icon(Icons.history_rounded,
                            color: BioColors.primary),
                        title: Text(t.title,
                            style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text(
                            findChapterById(t.chapterId)?.title ?? 'Biology'),
                        trailing: const Icon(Icons.arrow_forward_ios_rounded,
                            size: 14),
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
                  )),
            ],
          ],
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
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
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      subtitle,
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
