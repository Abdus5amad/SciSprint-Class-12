import 'package:flutter/services.dart';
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

  int _chaptersMastered() {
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
    final totalTopics = allBiologyTopics.length;
    final doneTopics = appState.completedTopicIds.length;
    final mistakeQuestions = appState.mistakeQuestionIds
        .map(findQuestionById)
        .whereType<BioQuestion>()
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          // Student Profile Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const BioLogo(size: 58),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appState.studentName,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'BioSprint 12 · PCB · Goal ${appState.studyGoalMinutes} min/day',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontSize: 12.5),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit name',
                    onPressed: () => _editName(context),
                    icon: const Icon(Icons.edit_rounded, size: 20),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Learning Statistics Grid
          Row(
            children: [
              Expanded(
                child: StatMiniCard(
                  icon: Icons.check_circle_rounded,
                  label: 'Topics Done',
                  value: '$doneTopics/$totalTopics',
                  color: BioColors.biology,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatMiniCard(
                  icon: Icons.workspace_premium_rounded,
                  label: 'Chapters Mastered',
                  value: '${_chaptersMastered()}',
                  color: BioColors.secondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: StatMiniCard(
                  icon: Icons.assignment_turned_in_rounded,
                  label: 'Tests Attempted',
                  value: '${appState.testResults.length}',
                  color: BioColors.physics,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatMiniCard(
                  icon: Icons.local_fire_department_rounded,
                  label: 'Study Streak',
                  value: '${appState.streakDays}d',
                  color: BioColors.warning,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          _SectionLabel('Saved & Revision'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.error_outline_rounded,
                      color: BioColors.error),
                  title: const Text('Mistake Notebook'),
                  subtitle: Text('${mistakeQuestions.length} questions saved'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => ProfileScreen.openMistakeNotebook(context, appState),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.bookmark_rounded,
                      color: BioColors.primary),
                  title: const Text('Bookmarked Topics'),
                  subtitle: Text('${appState.bookmarkedTopicIds.length} topics saved'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _openBookmarks(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          _SectionLabel('Study & Appearance'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: const Text('Theme Mode'),
                  subtitle: Text(appState.isDarkMode ? 'Dark Mode' : 'Light Mode'),
                  trailing: SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(
                          value: false, icon: Icon(Icons.light_mode_rounded, size: 16)),
                      ButtonSegment(
                          value: true, icon: Icon(Icons.dark_mode_rounded, size: 16)),
                    ],
                    selected: {appState.isDarkMode},
                    onSelectionChanged: (s) => appState.setDarkMode(s.first),
                    showSelectedIcon: false,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.text_fields_rounded),
                  title: const Text('Notes Text Size'),
                  subtitle: Text('${(appState.textScale * 100).round()}%'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _pickTextSize(context),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.timer_outlined),
                  title: const Text('Daily Study Goal'),
                  subtitle: Text('${appState.studyGoalMinutes} minutes / day'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _pickGoal(context),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_outlined),
                  title: const Text('Study Reminders'),
                  subtitle: const Text('Save daily reminder preference'),
                  value: appState.notificationsEnabled,
                  onChanged: (v) => appState.setNotificationsEnabled(v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          _SectionLabel('About & Support'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: const Text('About BioSprint'),
                  subtitle: const Text('Version 2.0.0 · BootScreen Labs'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showInfoDialog(
                    context,
                    'About BioSprint 12',
                    'BioSprint 12 — "Understand Biology. Remember Faster."\n\nA 100% offline Class 12 PCB (Biology, Chemistry & Physics) learning app by BootScreen Labs featuring structured notes, 15 zoomable vector diagrams, 60 unique mock tests (1,200 questions), and smart SM-2 flashcards.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text('Privacy Policy'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showInfoDialog(
                    context,
                    'Privacy Policy',
                    'BioSprint stores all your learning progress, bookmarks, test history, and preferences locally on your device using offline storage. No personal data is sold or transmitted to external servers.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: const Text('Terms & Conditions'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showInfoDialog(
                    context,
                    'Terms & Conditions',
                    'Educational content in BioSprint 12 is provided for revision and exam preparation. Always verify official syllabus updates from NCERT / your examination board.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.support_agent_rounded),
                  title: const Text('Contact Support'),
                  subtitle: const Text('bootscreencircle@gmail.com'),
                  trailing: const Icon(Icons.copy_rounded, size: 18),
                  onTap: () {
                    Clipboard.setData(
                        const ClipboardData(text: 'bootscreencircle@gmail.com'));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Support email copied!')),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.share_rounded),
                  title: const Text('Share App'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Clipboard.setData(const ClipboardData(
                      text:
                          'Check out BioSprint 12 — Understand Biology. Remember Faster! https://github.com/Abdus5amad/SciSprint-Class-12',
                    ));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('App share link copied to clipboard!')),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          Card(
            child: ListTile(
              leading: const Icon(Icons.delete_outline_rounded,
                  color: BioColors.error),
              title: const Text(
                'Reset Learning Progress',
                style: TextStyle(
                    color: BioColors.error, fontWeight: FontWeight.w700),
              ),
              onTap: () => _confirmReset(context),
            ),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(BuildContext context, String title, String body) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _pickTextSize(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('Notes Text Size'),
        children: [
          ('Compact (90%)', 0.9),
          ('Normal (100%)', 1.0),
          ('Large (115%)', 1.15),
          ('Extra Large (130%)', 1.3),
        ]
            .map((e) => SimpleDialogOption(
                  onPressed: () {
                    appState.setTextScale(e.$2);
                    Navigator.of(ctx).pop();
                  },
                  child: Text(e.$1),
                ))
            .toList(),
      ),
    );
  }

  void _pickGoal(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('Daily Study Goal'),
        children: [15, 20, 30, 45, 60, 90]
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
    final c = TextEditingController(text: appState.studentName);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Student Name'),
        content: TextField(controller: c, autofocus: true),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              appState.setStudentName(c.text);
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
          'This clears completed topics, mock test history, flashcards, bookmarks, and your Mistake Notebook from this device.',
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: BioColors.error),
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

  static void openMistakeNotebook(BuildContext context, AppState appState) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ListenableBuilder(
          listenable: appState,
          builder: (ctx, _) {
            final mistakes = appState.mistakeQuestionIds
                .map(findQuestionById)
                .whereType<BioQuestion>()
                .toList();
            return Scaffold(
              appBar: AppBar(title: const Text('Mistake Notebook')),
              body: mistakes.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'No mistakes yet! Missed questions from quizzes and mock tests appear here.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: mistakes.length,
                      itemBuilder: (_, i) {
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
                                          color: BioColors.success,
                                          fontWeight: FontWeight.w700)),
                                  const SizedBox(height: 4),
                                  Text(q.explanation),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton.icon(
                                      onPressed: () =>
                                          appState.removeMistake(q.id),
                                      icon: const Icon(Icons.check_rounded,
                                          size: 18),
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
            );
          },
        ),
      ),
    );
  }

  void _openBookmarks(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ListenableBuilder(
          listenable: appState,
          builder: (_, _) {
            final topics = appState.bookmarkedTopicIds
                .map(findTopicById)
                .whereType<BioTopic>()
                .toList();
            return Scaffold(
              appBar: AppBar(title: const Text('Bookmarked Topics')),
              body: topics.isEmpty
                  ? const Center(child: Text('No bookmarked topics yet.'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: topics.length,
                      itemBuilder: (_, i) {
                        final t = topics[i];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Card(
                            child: ListTile(
                              leading: Icon(Icons.bookmark_rounded,
                                  color: t.subject.color),
                              title: Text(t.title,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700)),
                              subtitle: Text(
                                  findChapterById(t.chapterId)?.title ??
                                      t.subject.label),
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
            );
          },
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.7,
            ),
      ),
    );
  }
}
