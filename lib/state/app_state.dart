import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/bio_models.dart';

class AppState extends ChangeNotifier {
  static const _kOnboardingDone = 'onboarding_done';
  static const _kStudentName = 'student_name';
  static const _kStudyGoal = 'study_goal_minutes';
  static const _kDarkMode = 'dark_mode';
  static const _kTextScale = 'text_scale';
  static const _kNotifications = 'notifications_enabled';
  static const _kCompletedTopics = 'completed_topics';
  static const _kRecentTopics = 'recent_topics';
  static const _kBookmarkedTopics = 'bookmarked_topics';
  static const _kSavedCards = 'saved_cards';
  static const _kSavedQuestions = 'saved_questions';
  static const _kMistakeQuestions = 'mistake_questions';
  static const _kFlashcardProgress = 'flashcard_progress';
  static const _kAttemptedCount = 'attempted_count';
  static const _kCorrectCount = 'correct_count';
  static const _kStreak = 'streak_days';
  static const _kLastStudyDate = 'last_study_date';
  static const _kStudyMinutesToday = 'study_minutes_today';
  static const _kTotalStudyMinutes = 'total_study_minutes';
  static const _kTestResults = 'test_results';
  static const _kOmrResults = 'omr_results';
  static const _kHandwrittenBookmarks = 'handwritten_bookmarks';
  static const _kCompletedMockIds = 'completed_mock_ids';
  static const _kDailyQDate = 'daily_q_date';
  static const _kDailyQChoice = 'daily_q_choice';
  static const _kPyqAttempts = 'pyq_attempts_map';
  static const _kPyqExamHistory = 'pyq_exam_history';

  SharedPreferences? _prefs;
  bool _loaded = false;

  bool onboardingDone = false;
  String studentName = 'Student';
  int studyGoalMinutes = 30;
  bool isDarkMode = true;
  double textScale = 1.0; // 0.9, 1.0, 1.15, 1.3
  bool notificationsEnabled = true;

  BioSubject activeSubject = BioSubject.biology;

  final Set<String> completedTopicIds = {};
  final List<String> recentTopicIds = [];
  final Set<String> bookmarkedTopicIds = {};
  final Set<String> handwrittenBookmarks = {};
  final Set<String> savedFlashcardIds = {};
  final Set<String> savedQuestionIds = {};
  final Set<String> mistakeQuestionIds = {};
  final Set<String> completedMockTestIds = {};
  final Map<String, FlashcardProgress> flashcardProgress = {};
  final Map<String, int> pyqAttempts = {};
  final List<TestResult> testResults = [];
  final List<TestResult> omrResults = [];
  final List<TestResult> pyqExamResults = [];

  int totalAttempted = 0;
  int totalCorrect = 0;
  int streakDays = 1;
  String lastStudyDate = '';
  int studyMinutesToday = 0;
  int totalStudyMinutes = 0;

  String dailyQDate = '';
  int? dailyQChoice;

  bool get isLoaded => _loaded;

  double get overallAccuracy =>
      totalAttempted == 0 ? 0 : (totalCorrect / totalAttempted) * 100.0;

  int get masteredFlashcardCount =>
      flashcardProgress.values.where((p) => p.isMastered).length;

  int get difficultFlashcardCount =>
      flashcardProgress.values.where((p) => p.needsRevision).length;

  bool get isDailyQuestionAnsweredToday =>
      dailyQDate == _todayKey() && dailyQChoice != null;

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    final p = _prefs!;

    onboardingDone = p.getBool(_kOnboardingDone) ?? false;
    studentName = p.getString(_kStudentName) ?? 'Student';
    studyGoalMinutes = p.getInt(_kStudyGoal) ?? 30;
    isDarkMode = p.getBool(_kDarkMode) ?? true;
    textScale = p.getDouble(_kTextScale) ?? 1.0;
    notificationsEnabled = p.getBool(_kNotifications) ?? true;

    completedTopicIds
      ..clear()
      ..addAll(p.getStringList(_kCompletedTopics) ?? const []);
    recentTopicIds
      ..clear()
      ..addAll(p.getStringList(_kRecentTopics) ?? const []);
    bookmarkedTopicIds
      ..clear()
      ..addAll(p.getStringList(_kBookmarkedTopics) ?? const []);
    handwrittenBookmarks
      ..clear()
      ..addAll(p.getStringList(_kHandwrittenBookmarks) ?? const []);
    savedFlashcardIds
      ..clear()
      ..addAll(p.getStringList(_kSavedCards) ?? const []);
    savedQuestionIds
      ..clear()
      ..addAll(p.getStringList(_kSavedQuestions) ?? const []);
    mistakeQuestionIds
      ..clear()
      ..addAll(p.getStringList(_kMistakeQuestions) ?? const []);
    completedMockTestIds
      ..clear()
      ..addAll(p.getStringList(_kCompletedMockIds) ?? const []);

    totalAttempted = p.getInt(_kAttemptedCount) ?? 0;
    totalCorrect = p.getInt(_kCorrectCount) ?? 0;
    streakDays = p.getInt(_kStreak) ?? 1;
    lastStudyDate = p.getString(_kLastStudyDate) ?? '';
    studyMinutesToday = p.getInt(_kStudyMinutesToday) ?? 0;
    totalStudyMinutes = p.getInt(_kTotalStudyMinutes) ?? 0;
    dailyQDate = p.getString(_kDailyQDate) ?? '';
    dailyQChoice =
        p.containsKey(_kDailyQChoice) ? p.getInt(_kDailyQChoice) : null;

    flashcardProgress.clear();
    final rawCards = p.getString(_kFlashcardProgress);
    if (rawCards != null && rawCards.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawCards) as Map<String, dynamic>;
        decoded.forEach((k, v) {
          if (v is Map<String, dynamic>) {
            flashcardProgress[k] = FlashcardProgress.fromJson(v);
          }
        });
      } catch (_) {}
    }

    testResults.clear();
    final rawResults = p.getString(_kTestResults);
    if (rawResults != null && rawResults.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawResults) as List<dynamic>;
        for (final item in decoded) {
          if (item is Map<String, dynamic>) {
            testResults.add(TestResult.fromJson(item));
          }
        }
      } catch (_) {}
    }

    omrResults.clear();
    final rawOmr = p.getString(_kOmrResults);
    if (rawOmr != null && rawOmr.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawOmr) as List<dynamic>;
        for (final item in decoded) {
          if (item is Map<String, dynamic>) {
            omrResults.add(TestResult.fromJson(item));
          }
        }
      } catch (_) {}
    }

    pyqAttempts.clear();
    final rawPyqAttempts = p.getString(_kPyqAttempts);
    if (rawPyqAttempts != null && rawPyqAttempts.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawPyqAttempts) as Map<String, dynamic>;
        decoded.forEach((k, v) {
          if (v is int) pyqAttempts[k] = v;
        });
      } catch (_) {}
    }

    pyqExamResults.clear();
    final rawPyqExams = p.getString(_kPyqExamHistory);
    if (rawPyqExams != null && rawPyqExams.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawPyqExams) as List<dynamic>;
        for (final item in decoded) {
          if (item is Map<String, dynamic>) {
            pyqExamResults.add(TestResult.fromJson(item));
          }
        }
      } catch (_) {}
    }

    _syncToday();
    _loaded = true;
    notifyListeners();
  }

  String _todayKey() {
    final now = DateTime.now();
    return '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  void _syncToday() {
    final today = _todayKey();
    if (lastStudyDate.isEmpty) {
      lastStudyDate = today;
      streakDays = 1;
      studyMinutesToday = 0;
      _saveMeta();
      return;
    }
    if (lastStudyDate != today) {
      final prev = DateTime.tryParse(lastStudyDate);
      final now = DateTime.now();
      final todayStart = DateTime(now.year, now.month, now.day);
      if (prev != null) {
        final prevStart = DateTime(prev.year, prev.month, prev.day);
        final diff = todayStart.difference(prevStart).inDays;
        if (diff == 1) {
          streakDays += 1;
        } else if (diff > 1) {
          streakDays = 1;
        }
      }
      studyMinutesToday = 0;
      lastStudyDate = today;
      dailyQChoice = null;
      _prefs?.remove(_kDailyQChoice);
      _saveMeta();
    }
  }

  void setActiveSubject(BioSubject subject) {
    if (activeSubject == subject) return;
    activeSubject = subject;
    notifyListeners();
  }

  Future<void> completeOnboarding({
    required String name,
    required int goalMinutes,
  }) async {
    studentName = name.trim().isEmpty ? 'Student' : name.trim();
    studyGoalMinutes = goalMinutes;
    onboardingDone = true;
    await _prefs?.setBool(_kOnboardingDone, true);
    await _prefs?.setString(_kStudentName, studentName);
    await _prefs?.setInt(_kStudyGoal, studyGoalMinutes);
    notifyListeners();
  }

  Future<void> setDarkMode(bool dark) async {
    isDarkMode = dark;
    await _prefs?.setBool(_kDarkMode, dark);
    notifyListeners();
  }

  Future<void> setTextScale(double scale) async {
    textScale = scale.clamp(0.85, 1.35);
    await _prefs?.setDouble(_kTextScale, textScale);
    notifyListeners();
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    notificationsEnabled = enabled;
    await _prefs?.setBool(_kNotifications, enabled);
    notifyListeners();
  }

  Future<void> setStudyGoal(int minutes) async {
    studyGoalMinutes = minutes;
    await _prefs?.setInt(_kStudyGoal, minutes);
    notifyListeners();
  }

  Future<void> setStudentName(String name) async {
    studentName = name.trim().isEmpty ? 'Student' : name.trim();
    await _prefs?.setString(_kStudentName, studentName);
    notifyListeners();
  }

  void answerDailyQuestion({
    required String questionId,
    required int selectedIndex,
    required bool isCorrect,
  }) {
    dailyQDate = _todayKey();
    dailyQChoice = selectedIndex;
    _prefs?.setString(_kDailyQDate, dailyQDate);
    _prefs?.setInt(_kDailyQChoice, selectedIndex);
    recordQuestionAttempt(questionId: questionId, isCorrect: isCorrect);
    addStudyMinutes(2);
  }

  void addStudyMinutes(int minutes) {
    if (minutes <= 0) return;
    _syncToday();
    studyMinutesToday += minutes;
    totalStudyMinutes += minutes;
    _saveMeta();
    notifyListeners();
  }

  void markTopicOpened(String topicId) {
    recentTopicIds.remove(topicId);
    recentTopicIds.insert(0, topicId);
    if (recentTopicIds.length > 15) {
      recentTopicIds.removeRange(15, recentTopicIds.length);
    }
    _prefs?.setStringList(_kRecentTopics, recentTopicIds);
    notifyListeners();
  }

  void toggleTopicCompleted(String topicId) {
    if (completedTopicIds.contains(topicId)) {
      completedTopicIds.remove(topicId);
    } else {
      completedTopicIds.add(topicId);
      addStudyMinutes(6);
    }
    _prefs?.setStringList(_kCompletedTopics, completedTopicIds.toList());
    notifyListeners();
  }

  void toggleTopicBookmark(String topicId) {
    if (!bookmarkedTopicIds.add(topicId)) {
      bookmarkedTopicIds.remove(topicId);
    }
    _prefs?.setStringList(_kBookmarkedTopics, bookmarkedTopicIds.toList());
    notifyListeners();
  }

  void toggleFlashcardBookmark(String cardId) {
    if (!savedFlashcardIds.add(cardId)) {
      savedFlashcardIds.remove(cardId);
    }
    _prefs?.setStringList(_kSavedCards, savedFlashcardIds.toList());
    notifyListeners();
  }

  void toggleQuestionBookmark(String questionId) {
    if (!savedQuestionIds.add(questionId)) {
      savedQuestionIds.remove(questionId);
    }
    _prefs?.setStringList(_kSavedQuestions, savedQuestionIds.toList());
    notifyListeners();
  }

  void recordQuestionAttempt({
    required String questionId,
    required bool isCorrect,
  }) {
    totalAttempted += 1;
    if (isCorrect) {
      totalCorrect += 1;
      mistakeQuestionIds.remove(questionId);
    } else {
      mistakeQuestionIds.add(questionId);
    }
    _prefs?.setInt(_kAttemptedCount, totalAttempted);
    _prefs?.setInt(_kCorrectCount, totalCorrect);
    _prefs?.setStringList(_kMistakeQuestions, mistakeQuestionIds.toList());
    notifyListeners();
  }

  void removeMistake(String questionId) {
    mistakeQuestionIds.remove(questionId);
    _prefs?.setStringList(_kMistakeQuestions, mistakeQuestionIds.toList());
    notifyListeners();
  }

  void reviewFlashcard({
    required String cardId,
    required bool knowIt,
  }) {
    final current = flashcardProgress[cardId] ?? const FlashcardProgress();
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    FlashcardProgress updated;

    if (knowIt) {
      final newReps = current.repetitions + 1;
      final newInterval = switch (newReps) {
        1 => 1,
        2 => 3,
        _ => (current.intervalDays * current.easeFactor).round().clamp(4, 60),
      };
      final newEase = (current.easeFactor + 0.08).clamp(1.3, 3.0);
      updated = FlashcardProgress(
        repetitions: newReps,
        intervalDays: newInterval,
        easeFactor: newEase,
        nextReviewEpochMs: nowMs + newInterval * Duration.millisecondsPerDay,
        needsRevision: false,
      );
    } else {
      final newEase = (current.easeFactor - 0.15).clamp(1.3, 3.0);
      updated = FlashcardProgress(
        repetitions: 0,
        intervalDays: 0,
        easeFactor: newEase,
        nextReviewEpochMs: nowMs + 10 * Duration.millisecondsPerMinute,
        needsRevision: true,
      );
    }

    flashcardProgress[cardId] = updated;
    final map = <String, dynamic>{};
    flashcardProgress.forEach((k, v) => map[k] = v.toJson());
    _prefs?.setString(_kFlashcardProgress, jsonEncode(map));
    notifyListeners();
  }

  void saveTestResult(TestResult result, {String? mockTestId}) {
    testResults.insert(0, result);
    if (testResults.length > 50) {
      testResults.removeRange(50, testResults.length);
    }
    if (mockTestId != null && mockTestId.isNotEmpty) {
      completedMockTestIds.add(mockTestId);
      _prefs?.setStringList(
          _kCompletedMockIds, completedMockTestIds.toList());
    }
    final mins = (result.secondsTaken / 60).ceil().clamp(1, 60);
    addStudyMinutes(mins);
    final encoded = jsonEncode(testResults.map((r) => r.toJson()).toList());
    _prefs?.setString(_kTestResults, encoded);
    notifyListeners();
  }

  void toggleHandwrittenBookmark(String noteId) {
    if (!handwrittenBookmarks.add(noteId)) {
      handwrittenBookmarks.remove(noteId);
    }
    _prefs?.setStringList(
        _kHandwrittenBookmarks, handwrittenBookmarks.toList());
    notifyListeners();
  }

  void saveOmrResult(TestResult result) {
    omrResults.insert(0, result);
    if (omrResults.length > 100) {
      omrResults.removeRange(100, omrResults.length);
    }
    final mins = (result.secondsTaken / 60).ceil().clamp(1, 60);
    addStudyMinutes(mins);
    final encoded = jsonEncode(omrResults.map((r) => r.toJson()).toList());
    _prefs?.setString(_kOmrResults, encoded);
    notifyListeners();
  }

  ({int attempts, int lastScore, int bestScore, int maxScore}) omrSetStats(
      String setId) {
    final matching = omrResults.where((r) => r.setId == setId).toList();
    if (matching.isEmpty) {
      return (attempts: 0, lastScore: 0, bestScore: 0, maxScore: 0);
    }
    int best = matching.first.score;
    for (final r in matching) {
      if (r.score > best) best = r.score;
    }
    return (
      attempts: matching.length,
      lastScore: matching.first.score,
      bestScore: best,
      maxScore: matching.first.maxScore,
    );
  }

  void recordPyqAnswer({
    required String questionId,
    required int selectedIndex,
    required bool isCorrect,
  }) {
    final alreadyAttempted = pyqAttempts.containsKey(questionId);
    pyqAttempts[questionId] = selectedIndex;
    _prefs?.setString(_kPyqAttempts, jsonEncode(pyqAttempts));
    if (!alreadyAttempted) {
      totalAttempted += 1;
      if (isCorrect) {
        totalCorrect += 1;
        mistakeQuestionIds.remove(questionId);
      } else {
        mistakeQuestionIds.add(questionId);
      }
      _prefs?.setInt(_kAttemptedCount, totalAttempted);
      _prefs?.setInt(_kCorrectCount, totalCorrect);
      _prefs?.setStringList(_kMistakeQuestions, mistakeQuestionIds.toList());
    } else if (isCorrect) {
      mistakeQuestionIds.remove(questionId);
      _prefs?.setStringList(_kMistakeQuestions, mistakeQuestionIds.toList());
    }
    notifyListeners();
  }

  void resetPyqForIds(Iterable<String> ids) {
    var changed = false;
    for (final id in ids) {
      if (pyqAttempts.remove(id) != null) changed = true;
    }
    if (!changed) return;
    _prefs?.setString(_kPyqAttempts, jsonEncode(pyqAttempts));
    notifyListeners();
  }

  void savePyqExamResult(TestResult result) {
    pyqExamResults.insert(0, result);
    if (pyqExamResults.length > 50) {
      pyqExamResults.removeRange(50, pyqExamResults.length);
    }
    final mins = (result.secondsTaken / 60).ceil().clamp(1, 60);
    addStudyMinutes(mins);
    final encoded =
        jsonEncode(pyqExamResults.map((r) => r.toJson()).toList());
    _prefs?.setString(_kPyqExamHistory, encoded);
    notifyListeners();
  }

  Future<void> resetAllProgress() async {
    completedTopicIds.clear();
    recentTopicIds.clear();
    bookmarkedTopicIds.clear();
    handwrittenBookmarks.clear();
    savedFlashcardIds.clear();
    savedQuestionIds.clear();
    mistakeQuestionIds.clear();
    completedMockTestIds.clear();
    flashcardProgress.clear();
    pyqAttempts.clear();
    testResults.clear();
    omrResults.clear();
    pyqExamResults.clear();
    totalAttempted = 0;
    totalCorrect = 0;
    streakDays = 1;
    studyMinutesToday = 0;
    totalStudyMinutes = 0;
    dailyQChoice = null;
    lastStudyDate = _todayKey();

    for (final key in [
      _kCompletedTopics,
      _kRecentTopics,
      _kOmrResults,
      _kPyqAttempts,
      _kPyqExamHistory,
      _kHandwrittenBookmarks,
      _kBookmarkedTopics,
      _kSavedCards,
      _kSavedQuestions,
      _kMistakeQuestions,
      _kCompletedMockIds,
      _kFlashcardProgress,
      _kTestResults,
      _kAttemptedCount,
      _kCorrectCount,
      _kDailyQChoice,
    ]) {
      await _prefs?.remove(key);
    }
    await _saveMeta();
    notifyListeners();
  }

  Future<void> _saveMeta() async {
    await _prefs?.setInt(_kStreak, streakDays);
    await _prefs?.setString(_kLastStudyDate, lastStudyDate);
    await _prefs?.setInt(_kStudyMinutesToday, studyMinutesToday);
    await _prefs?.setInt(_kTotalStudyMinutes, totalStudyMinutes);
  }
}
