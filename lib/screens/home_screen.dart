import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/mock_test_repository.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/progress_widgets.dart';
import '../widgets/tactile_components.dart';
import 'exam_booster_screen.dart';
import 'exam_tools_screen.dart';
import 'flashcards_screen.dart';
import 'handwritten_notes_screen.dart';
import 'omr_exam_screen.dart';
import 'practice_screen.dart';
import 'pyq_bank_screen.dart';
import 'topic_detail_screen.dart';

/// Home Dashboard matching the exact top-to-bottom reference screenshot layout,
/// strictly tailored to **Class 12 PCB · CBSE (NCERT)**.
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
    final c =
        await MockTestRepository.instance.loadQuestions(BioSubject.chemistry);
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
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
      backgroundColor: isDark ? Colors.black : BioColors.bgLight,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            // 1. Header
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _greeting(),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? const Color(0xFF9CA3AF)
                              : BioColors.textSecondaryLight,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        appState.studentName,
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.6,
                          height: 1.12,
                          color: isDark
                              ? Colors.white
                              : BioColors.textPrimaryLight,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Class 12 PCB · CBSE (NCERT)',
                        style: TextStyle(
                          fontSize: 12.2,
                          color: isDark
                              ? const Color(0xFF9CA3AF)
                              : BioColors.textSecondaryLight,
                        ),
                      ),
                    ],
                  ),
                ),
                TactileScale(
                  onTap: () => onNavigateTab(4),
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF181B23) : Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF282C38)
                            : BioColors.borderLight,
                      ),
                    ),
                    child: Icon(
                      Icons.settings_outlined,
                      size: 20,
                      color: isDark ? Colors.white : BioColors.textPrimaryLight,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // 2. CHOOSE YOUR SUBJECT (3 side-by-side tinted cards)
            Text(
              'CHOOSE YOUR SUBJECT',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.9,
                color: isDark
                    ? const Color(0xFF8A91A2)
                    : BioColors.textSecondaryLight,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: BioSubject.values.asMap().entries.map((entry) {
                final i = entry.key;
                final subj = entry.value;
                final subjTopics = topicsForSubject(subj);
                final doneT = subjTopics
                    .where((t) => appState.completedTopicIds.contains(t.id))
                    .length;
                final pct = subjTopics.isEmpty
                    ? 0
                    : ((doneT / subjTopics.length) * 100).round();

                final (tintBg, badgeBg, borderCol) = switch (subj) {
                  BioSubject.biology => (
                      isDark
                          ? const Color(0xFF0F261A)
                          : const Color(0xFFE6F8EE),
                      const Color(0xFF22C55E),
                      const Color(0xFF22C55E),
                    ),
                  BioSubject.chemistry => (
                      isDark
                          ? const Color(0xFF0D2330)
                          : const Color(0xFFE5F6FC),
                      const Color(0xFF06B6D4),
                      const Color(0xFF06B6D4),
                    ),
                  BioSubject.physics => (
                      isDark
                          ? const Color(0xFF191C36)
                          : const Color(0xFFEEECFE),
                      const Color(0xFF8F98F5),
                      const Color(0xFF8F98F5),
                    ),
                };

                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: i == 0 ? 0 : 4.5,
                      right: i == 2 ? 0 : 4.5,
                    ),
                    child: TactileScale(
                      onTap: () {
                        appState.setActiveSubject(subj);
                        onNavigateTab(1);
                      },
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(11, 13, 10, 12),
                        decoration: BoxDecoration(
                          color: tintBg,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: borderCol.withValues(alpha: 0.32),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: badgeBg,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                subj.icon,
                                size: 18,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              subj.label,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: isDark
                                    ? Colors.white
                                    : BioColors.textPrimaryLight,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '$doneT/${subjTopics.length} · $pct%',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: borderCol,
                                fontFeatures: const [
                                  FontFeature.tabularFigures()
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),

            // 3. Full PCB Mock Test horizontal bar card
            TactileScale(
              onTap: () => _openFullPcbMock(context),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF151821) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark
                        ? const Color(0xFF262A36)
                        : BioColors.borderLight,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Full PCB Mock Test',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                              color: isDark
                                  ? Colors.white
                                  : BioColors.textPrimaryLight,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Bio + Chem + Phy · 20 mixed MCQs · 20 min',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark
                                  ? const Color(0xFF9CA3AF)
                                  : BioColors.textSecondaryLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: BioColors.primary,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            // 4. CONTINUE LEARNING large emerald gradient card with WHITE Resume pill
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF133824), Color(0xFF0D2318)],
                ),
                border: Border.all(
                  color: const Color(0xFF1E5C3B).withValues(alpha: 0.7),
                ),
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
                          color: Colors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          'CONTINUE LEARNING',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.7,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1F3828),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.local_fire_department_rounded,
                                size: 13, color: Color(0xFFFBBF24)),
                            const SizedBox(width: 3),
                            Text(
                              '${appState.streakDays}d streak',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 10.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    continueChapter != null
                        ? 'Chapter ${continueChapter.ncertNumber}: ${continueChapter.title}'
                        : continueTopic.subject.label,
                    style: const TextStyle(
                      color: Color(0xFF9DE6BE),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    continueTopic.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      letterSpacing: -0.35,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(
                        '${continueTopic.estimatedMinutes} min · ${continueTopic.questions.length} Qs',
                        style: const TextStyle(
                          color: Color(0xFFA8CBB7),
                          fontSize: 12.2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      TactileScale(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => TopicDetailScreen(
                                topic: continueTopic,
                                appState: appState,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.play_arrow_rounded,
                                  color: Colors.black, size: 18),
                              SizedBox(width: 4),
                              Text(
                                'Resume',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 5. Progress pills (Daily Goal & Syllabus)
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 13, vertical: 13),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF171A22) : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF252936)
                            : BioColors.borderLight,
                      ),
                    ),
                    child: Row(
                      children: [
                        BioProgressRing(
                          progress: goalProgress,
                          size: 42,
                          strokeWidth: 4.5,
                          color: BioColors.primary,
                          child: Text(
                            '${(goalProgress * 100).round()}%',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Daily Goal',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                '${appState.studyMinutesToday}/${appState.studyGoalMinutes} min',
                                style: TextStyle(
                                  fontSize: 11.2,
                                  color: isDark
                                      ? const Color(0xFF9CA3AF)
                                      : BioColors.textSecondaryLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 13, vertical: 13),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF171A22) : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF252936)
                            : BioColors.borderLight,
                      ),
                    ),
                    child: Row(
                      children: [
                        BioProgressRing(
                          progress: overallProgress,
                          size: 42,
                          strokeWidth: 4.5,
                          color: const Color(0xFF8F98F5),
                          child: Text(
                            '${(overallProgress * 100).round()}%',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Syllabus',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                '$doneTopics/${allTopics.length} topics',
                                style: TextStyle(
                                  fontSize: 11.2,
                                  color: isDark
                                      ? const Color(0xFF9CA3AF)
                                      : BioColors.textSecondaryLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // 6. Quick Access (2×2 tall cards)
            const _SectionTitle('Quick Access'),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 11,
              mainAxisSpacing: 11,
              childAspectRatio: 1.24,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _RefToolCard(
                  icon: Icons.auto_awesome_rounded,
                  iconBg: const Color(0xFF202242),
                  iconColor: const Color(0xFF939CF8),
                  title: 'Exam Booster',
                  subtitle: 'Differences & Q&A',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ExamBoosterScreen(appState: appState),
                    ),
                  ),
                ),
                _RefToolCard(
                  icon: Icons.layers_rounded,
                  iconBg: const Color(0xFF2B1C14),
                  iconColor: const Color(0xFFFCA46E),
                  title: 'Daily 10 Cards',
                  subtitle: 'Active recall',
                  onTap: () => _openDailyTenCards(context),
                ),
                _RefToolCard(
                  icon: Icons.edit_note_rounded,
                  iconBg: const Color(0xFF102A1C),
                  iconColor: const Color(0xFF34D37B),
                  title: 'Handwritten Notes',
                  subtitle: '37 chapters & diagrams',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          HandwrittenNotesScreen(appState: appState),
                    ),
                  ),
                ),
                _RefToolCard(
                  icon: Icons.fact_check_outlined,
                  iconBg: const Color(0xFF2E2712),
                  iconColor: const Color(0xFFF5C842),
                  title: 'OMR Practice',
                  subtitle: '10 sets/subject · Timed',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OmrHubScreen(appState: appState),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // 7. Exam Prep Tools (2×3 tall cards)
            const _SectionTitle('Exam Prep Tools'),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 11,
              mainAxisSpacing: 11,
              childAspectRatio: 1.24,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _RefToolCard(
                  icon: Icons.history_edu_rounded,
                  iconBg: const Color(0xFF102A1C),
                  iconColor: const Color(0xFF34D37B),
                  title: 'PYQ & Exam Bank',
                  subtitle: '1,500 NCERT & Board Qs',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PyqBankScreen(appState: appState),
                    ),
                  ),
                ),
                _RefToolCard(
                  icon: Icons.calculate_outlined,
                  iconBg: const Color(0xFF2B1C14),
                  iconColor: const Color(0xFFFCA46E),
                  title: 'Formula Bank',
                  subtitle: 'Equations & Key Qs',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const FormulaBankScreen(),
                    ),
                  ),
                ),
                _RefToolCard(
                  icon: Icons.hub_outlined,
                  iconBg: const Color(0xFF1E2042),
                  iconColor: const Color(0xFF939CF8),
                  title: 'Diagram Lab',
                  subtitle: 'Zoomable NCERT diagrams',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const DiagramLabScreen(),
                    ),
                  ),
                ),
                _RefToolCard(
                  icon: Icons.lightbulb_outline_rounded,
                  iconBg: const Color(0xFF2E2712),
                  iconColor: const Color(0xFFF5C842),
                  title: 'Memory Tricks',
                  subtitle: 'Mnemonics & quick tables',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const MemoryTricksScreen(),
                    ),
                  ),
                ),
                _RefToolCard(
                  icon: Icons.menu_book_outlined,
                  iconBg: const Color(0xFF2B1C14),
                  iconColor: const Color(0xFFFCA46E),
                  title: 'Definitions',
                  subtitle: 'A–Z & chapter terms',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const DefinitionsScreen(),
                    ),
                  ),
                ),
                _RefToolCard(
                  icon: Icons.library_books_outlined,
                  iconBg: const Color(0xFF102A1C),
                  iconColor: const Color(0xFF34D37B),
                  title: 'Practice & Mocks',
                  subtitle: '20 mocks/subject',
                  onTap: () => onNavigateTab(3),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // 8. Recently Studied (horizontal strip, shown ONCE)
            if (recentTopics.isNotEmpty) ...[
              const _SectionTitle('Recently Studied'),
              SizedBox(
                height: 92,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: recentTopics.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (_, i) {
                    final t = recentTopics[i];
                    final isDone = appState.completedTopicIds.contains(t.id);
                    return TactileScale(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => TopicDetailScreen(
                            topic: t,
                            appState: appState,
                          ),
                        ),
                      ),
                      child: Container(
                        width: 228,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF171A22) : Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isDark
                                ? const Color(0xFF252936)
                                : BioColors.borderLight,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '${t.subject.label} · ${t.estimatedMinutes} min',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: t.subject.color,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  isDone ? 'Done' : 'In progress',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: isDark
                                        ? const Color(0xFF9CA3AF)
                                        : BioColors.textSecondaryLight,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              t.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                height: 1.25,
                                color: isDark
                                    ? Colors.white
                                    : BioColors.textPrimaryLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],

            // 9. Daily Revision Test card
            TactileScale(
              onTap: () => _openDailyRevisionTest(context),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF171A22) : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isDark
                        ? const Color(0xFF252936)
                        : BioColors.borderLight,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2B1C14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.quiz_outlined,
                        color: Color(0xFFFCA46E),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Daily Revision Test',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                              color: isDark
                                  ? Colors.white
                                  : BioColors.textPrimaryLight,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '1,200 offline Qs · ${appState.masteredFlashcardCount} cards mastered',
                            style: TextStyle(
                              fontSize: 11.8,
                              color: isDark
                                  ? const Color(0xFF9CA3AF)
                                  : BioColors.textSecondaryLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: isDark
                          ? const Color(0xFF9CA3AF)
                          : BioColors.textSecondaryLight,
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

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
      ),
    );
  }
}

class _RefToolCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _RefToolCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TactileScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF171A22) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? const Color(0xFF232734) : BioColors.borderLight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, color: iconColor, size: 19),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14.2,
                    height: 1.18,
                    color: isDark ? Colors.white : BioColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.2,
                    height: 1.25,
                    color: isDark
                        ? const Color(0xFF9CA3AF)
                        : BioColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
