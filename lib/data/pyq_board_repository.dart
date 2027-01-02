import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../models/bio_models.dart';
import 'biology_chapters.dart';

class PyqBoardItem {
  final String id;
  final BioSubject subject;
  final String chapterId;
  final String chapterLabel;
  final String topic;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String difficulty; // Easy | Medium | Hard
  final String questionType; // MCQ | Numerical | Assertion-Reason | etc.
  final String sourceType; // EXACT_PYQ | BOARD_PRACTICE
  final int? boardYear; // null unless verified against an official CBSE paper
  final String ncertRef;
  final String sourceLabel; // Honestly labeled, no fabricated paper codes
  final String boardTip;

  const PyqBoardItem({
    required this.id,
    required this.subject,
    required this.chapterId,
    required this.chapterLabel,
    required this.topic,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.difficulty,
    required this.questionType,
    required this.sourceType,
    required this.boardYear,
    required this.ncertRef,
    required this.sourceLabel,
    required this.boardTip,
  });

  String get correctOption =>
      (correctIndex >= 0 && correctIndex < options.length)
          ? options[correctIndex]
          : '';
}

List<Map<String, dynamic>> _decodePyqJson(String raw) {
  final decoded = jsonDecode(raw) as List<dynamic>;
  return decoded.cast<Map<String, dynamic>>();
}

/// Loads **500 unique Class 12 Board Practice & NCERT questions per subject**
/// (1,500 total: 500 Biology + 500 Chemistry + 500 Physics) strictly offline from
/// `assets/data/pyq_*.json` covering all 37 NCERT Class 12 chapters.
/// JSON parsing runs in a background isolate via [compute] to avoid main-thread jank.
/// Never fabricates official CBSE paper years or exact PYQ labels.
class PyqBoardRepository {
  PyqBoardRepository._();
  static final PyqBoardRepository instance = PyqBoardRepository._();

  final Map<BioSubject, List<PyqBoardItem>> _cache = {};
  final Map<BioSubject, Map<String, List<PyqBoardItem>>> _byChapter = {};
  final Map<BioSubject, Map<String, List<String>>> _topicsByChapter = {};

  static const int questionsPerSubject = 500;

  static String _assetFor(BioSubject s) => switch (s) {
        BioSubject.biology => 'assets/data/pyq_biology.json',
        BioSubject.chemistry => 'assets/data/pyq_chemistry.json',
        BioSubject.physics => 'assets/data/pyq_physics.json',
      };

  static String _boardTipFor(BioSubject s, String diff) => switch (s) {
        BioSubject.biology => diff == 'h'
            ? 'High-yield NCERT line — verify exact terminology and examples before answering.'
            : 'Focus on structure–function links and exact biological terms for full marks.',
        BioSubject.chemistry => diff == 'h'
            ? 'Double-check reaction conditions, reagents, units, and sign conventions.'
            : 'Recall the named reaction, rule, or formula directly tied to this NCERT concept.',
        BioSubject.physics => diff == 'h'
            ? 'Write the formula first, verify SI units & powers of 10, then substitute values.'
            : 'Check vector direction, sign convention, and direct proportionality relations.',
      };

  static String _sourceLabelFor(String sourceType, int? boardYear) {
    if (sourceType == 'EXACT_PYQ') {
      return boardYear != null
          ? 'Verified PYQ · CBSE $boardYear'
          : 'Verified PYQ';
    }
    if (sourceType == 'NCERT_PRACTICE') {
      return 'NCERT Practice';
    }
    return 'Board Practice · NCERT';
  }

  Future<List<PyqBoardItem>> loadForSubject(BioSubject subject) async {
    final existing = _cache[subject];
    if (existing != null &&
        _byChapter.containsKey(subject) &&
        _topicsByChapter.containsKey(subject)) {
      return existing;
    }

    final raw = await rootBundle.loadString(_assetFor(subject));
    final list = await compute(_decodePyqJson, raw);

    final seen = <String>{};
    final items = <PyqBoardItem>[];
    final chapMap = <String, List<PyqBoardItem>>{};
    final topicSetMap = <String, Set<String>>{};

    for (final m in list) {
      if (items.length >= questionsPerSubject) break;
      final id = m['id'] as String;
      if (!seen.add(id)) continue;
      final chapId = m['c'] as String;
      final ch = findChapterById(chapId);
      final chapLabel = ch != null
          ? 'Ch ${ch.ncertNumber.toString().padLeft(2, '0')} · ${ch.title}'
          : subject.label;
      final diffCode = (m['d'] as String? ?? 'm').toLowerCase();
      final diffLabel = switch (diffCode) {
        'e' => 'Easy',
        'h' => 'Hard',
        _ => 'Medium',
      };
      final sourceType = (m['sourceType'] as String? ?? 'BOARD_PRACTICE');
      final boardYear = m['boardYear'] as int?;
      final topic = (m['topic'] as String? ?? '').trim();
      final questionType = (m['type'] as String? ?? 'MCQ').trim();
      final ncertRef = (m['ncertRef'] as String? ?? chapLabel).trim();

      final item = PyqBoardItem(
        id: id,
        subject: subject,
        chapterId: chapId,
        chapterLabel: chapLabel,
        topic: topic,
        question: m['q'] as String,
        options: List<String>.unmodifiable(
          (m['o'] as List<dynamic>).cast<String>(),
        ),
        correctIndex: m['a'] as int,
        explanation: m['e'] as String,
        difficulty: diffLabel,
        questionType: questionType,
        sourceType: sourceType,
        boardYear: boardYear,
        ncertRef: ncertRef,
        sourceLabel: _sourceLabelFor(sourceType, boardYear),
        boardTip: _boardTipFor(subject, diffCode),
      );
      items.add(item);
      (chapMap[chapId] ??= <PyqBoardItem>[]).add(item);
      if (topic.isNotEmpty) {
        (topicSetMap[chapId] ??= <String>{}).add(topic);
      }
    }

    final builtItems = List<PyqBoardItem>.unmodifiable(items);
    final builtByChapter = Map<String, List<PyqBoardItem>>.unmodifiable({
      for (final e in chapMap.entries)
        e.key: List<PyqBoardItem>.unmodifiable(e.value),
    });
    final builtTopicsByChapter = Map<String, List<String>>.unmodifiable({
      for (final e in topicSetMap.entries)
        e.key: List<String>.unmodifiable(e.value.toList()..sort()),
    });

    // Commit indexes atomically before populating _cache so a subject is never
    // cached with missing chapter/topic maps.
    _byChapter[subject] = builtByChapter;
    _topicsByChapter[subject] = builtTopicsByChapter;
    _cache[subject] = builtItems;
    return builtItems;
  }

  /// O(1) lookup for questions belonging to [chapterId] once [subject] is loaded.
  List<PyqBoardItem> getChapterItems(BioSubject subject, String chapterId) {
    return _byChapter[subject]?[chapterId] ?? const <PyqBoardItem>[];
  }

  /// O(1) lookup for distinct verified topics inside [chapterId].
  List<String> getTopicsForChapter(BioSubject subject, String chapterId) {
    return _topicsByChapter[subject]?[chapterId] ?? const <String>[];
  }

  /// Returns only questions belonging to [chapterId] for [subject].
  Future<List<PyqBoardItem>> loadForChapter(
    BioSubject subject,
    String chapterId,
  ) async {
    await loadForSubject(subject);
    return getChapterItems(subject, chapterId);
  }
}
