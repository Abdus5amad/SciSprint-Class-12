import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/bio_logo.dart';
import '../widgets/progress_widgets.dart';
import 'topic_detail_screen.dart';

class ProfileScreen extends StatelessWidget {
  final AppState appState;

  const ProfileScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final totalTopics = allBiologyTopics.length;
    final doneTopics = appState.completedTopicIds.length;
    final bookmarkedTopics = appState.bookmarkedTopicIds
        .map(findTopicById)
        .whereType<BioTopic>()
        .toList();
    final mistakeQuestions = appState.mistakeQuestionIds
        .map(findQuestionById)
        .whereType<BioQuestion>()
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Progress')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          // Student card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const BioLogo(size: 56),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appState.studentName,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Class 10 · Biology · Daily Goal ${appState.studyGoalMinutes}m',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Stats Grid
          Row(
            children: [
              Expanded(
                child: StatMiniCard(
                  icon: Icons.check_circle_rounded,
                  label: 'Topics Done',
                  value: '$doneTopics/$totalTopics',
                  color: BioColors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatMiniCard(
                  icon: Icons.style_rounded,
                  label: 'Mastered Cards',
                  value: '${appState.masteredFlashcardCount}',
                  color: BioColors.accentPurple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: StatMiniCard(
                  icon: Icons.track_changes_rounded,
                  label: 'Accuracy',
                  value: '${appState.overallAccuracy.round()}%',
                  color: BioColors.accentBlue,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatMiniCard(
                  icon: Icons.local_fire_department_rounded,
                  label: 'Study Time',
                  value: '${appState.totalStudyMinutes}m',
                  color: BioColors.accentAmber,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Mistake Notebook & Bookmarks
          Text('Saved & Review',
              style:
                  Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 17)),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.error_outline_rounded,
                      color: BioColors.accentCoral),
                  title: const Text('Mistake Notebook'),
                  subtitle: Text('${mistakeQuestions.length} questions to review'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _openMistakeNotebook(context, mistakeQuestions),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.bookmark_rounded,
                      color: BioColors.primary),
                  title: const Text('Bookmarked Topics'),
                  subtitle: Text('${bookmarkedTopics.length} saved topics'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _openBookmarks(context, bookmarkedTopics),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Settings
          Text('Preferences',
              style:
                  Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 17)),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Icon(appState.isDarkMode
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded),
                  title: const Text('Dark Theme'),
                  value: appState.isDarkMode,
                  onChanged: (v) => appState.setDarkMode(v),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.timer_outlined),
                  title: const Text('Daily Study Goal'),
                  subtitle: Text('${appState.studyGoalMinutes} minutes / day'),
                  trailing: const Icon(Icons.edit_rounded, size: 18),
                  onTap: () => _pickGoal(context),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.person_outline_rounded),
                  title: const Text('Edit Name'),
                  subtitle: Text(appState.studentName),
                  trailing: const Icon(Icons.edit_rounded, size: 18),
                  onTap: () => _editName(context),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.delete_outline_rounded,
                      color: BioColors.accentCoral),
                  title: const Text('Reset All Progress',
                      style: TextStyle(color: BioColors.accentCoral)),
                  onTap: () => _confirmReset(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'BioSprint v1.0.0 · Understand Biology. Remember Faster.\nBuilt by BootScreen Labs · Works 100% offline',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _openMistakeNotebook(
      BuildContext context, List<BioQuestion> mistakes) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Mistake Notebook')),
          body: mistakes.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'No mistakes yet! Questions you miss will appear here so you can revise them.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: mistakes.length,
                  itemBuilder: (ctx, i) {
                    final q = mistakes[i];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(q.prompt,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700)),
                              const SizedBox(height: 6),
                              Text('Answer: ${q.answer}',
                                  style: const TextStyle(
                                      color: BioColors.primary,
                                      fontWeight: FontWeight.w700)),
                              const SizedBox(height: 4),
                              Text(q.explanation),
                              const SizedBox(height: 8),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton.icon(
                                  onPressed: () {
                                    appState.removeMistake(q.id);
                                    Navigator.of(ctx).pop();
                                  },
                                  icon: const Icon(Icons.check_rounded, size: 18),
                                  label: const Text('Mark Revised'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }

  void _openBookmarks(BuildContext context, List<BioTopic> topics) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Bookmarked Topics')),
          body: topics.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('No bookmarked topics yet.'),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: topics.length,
                  itemBuilder: (_, i) {
                    final t = topics[i];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: ListTile(
                          leading: const Icon(Icons.bookmark_rounded,
                              color: BioColors.primary),
                          title: Text(t.title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(
                              findChapterById(t.chapterId)?.title ?? 'Biology'),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => TopicDetailScreen(
                                topic: t,
                                appState: appState,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }

  void _pickGoal(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('Daily Study Goal'),
        children: [10, 20, 30, 45, 60]
            .map((m) => SimpleDialogOption(
                  onPressed: () {
                    appState.setStudyGoal(m);
                    Navigator.of(ctx).pop();
                  },
                  child: Text('$m minutes / day'),
                ))
            .toList(),
      ),
    );
  }

  void _editName(BuildContext context) {
    final controller = TextEditingController(text: appState.studentName);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Name'),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              appState.setStudentName(controller.text);
              Navigator.of(ctx).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _confirmReset(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset All Progress?'),
        content: const Text(
          'This clears completed topics, flashcard progress, bookmarks, mistakes, and test history on this device.',
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: BioColors.accentCoral),
            onPressed: () {
              appState.resetAllProgress();
              Navigator.of(ctx).pop();
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
