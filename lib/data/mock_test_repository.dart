import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/bio_models.dart';

class MockTestRepository {
  MockTestRepository._();
  static final MockTestRepository instance = MockTestRepository._();

  final Map<BioSubject, List<BioQuestion>> _cache = {};
  final Map<BioSubject, List<MockTestMeta>> _mockTestsCache = {};

  Future<List<BioQuestion>> loadQuestions(BioSubject subject) async {
    if (_cache.containsKey(subject)) return _cache[subject]!;
    final raw = await rootBundle.loadString('assets/data/mock_${subject.code}.json');
    final list = jsonDecode(raw) as List<dynamic>;
    final questions = list
        .whereType<Map<String, dynamic>>()
        .map((m) => BioQuestion.fromJson(m, subject: subject))
        .toList(growable: false);
    _cache[subject] = questions;
    return questions;
  }

  /// Returns 20 distinct mock tests (20 unique questions each) per subject.
  Future<List<MockTestMeta>> getMockTests(BioSubject subject) async {
    if (_mockTestsCache.containsKey(subject)) return _mockTestsCache[subject]!;
    final all = await loadQuestions(subject);
    const perTest = 20;
    const totalTests = 20;
    final focuses = switch (subject) {
      BioSubject.biology => const [
          'Flowering Plants & Microsporogenesis',
          'Double Fertilisation & Seed Biology',
          'Pollination & Apomixis Mastery',
          'Human Reproduction & Gametes',
          'Menstrual Cycle & Pregnancy Hormones',
          'Molecular Basis & DNA Packaging',
          'Replication, Transcription & Enzymes',
          'Genetic Code, Operon & VNTR',
          'Biotechnology Tools & Vectors',
          'PCR, Gel Electrophoresis & Processes',
          'Mixed Board Drill #1',
          'Mixed Board Drill #2',
          'Chargaff Rule & Ratios Sprint',
          'NEET Foundation Numericals #1',
          'NEET Foundation Numericals #2',
          'PCR Amplification Drill',
          'Codons & Translation Maths #1',
          'Codons & Translation Maths #2',
          'Full Biology Revision #1',
          'Full Biology Revision #2',
        ],
      BioSubject.chemistry => const [
          'Solutions & Laws Foundation',
          'Electrochemistry & Conductance',
          'Coordination Compounds Core',
          'Molality Numericals #1',
          'Molality Numericals #2',
          'Molality Numericals #3',
          'Molality Numericals #4',
          'Osmotic Pressure Sprint #1',
          'Osmotic Pressure Sprint #2',
          'Osmotic Pressure Sprint #3',
          'Osmotic Pressure Sprint #4',
          'Faraday’s Laws & Charge #1',
          'Faraday’s Laws & Charge #2',
          'Faraday’s Laws & Charge #3',
          'Faraday’s Laws & Charge #4',
          'Gibbs Free Energy ΔG° #1',
          'Gibbs Free Energy ΔG° #2',
          'Gibbs Free Energy ΔG° #3',
          'Gibbs Free Energy ΔG° #4',
          'Full Chemistry Grand Drill',
        ],
      BioSubject.physics => const [
          'Electrostatics & Laws Core',
          'Current & Optics Concepts',
          'Lens Power & Dioptre #1',
          'Lens Power & Dioptre #2',
          'Lens Power & Dioptre #3',
          'Ohm’s Law Sprint #1',
          'Ohm’s Law Sprint #2',
          'Ohm’s Law Sprint #3',
          'Ohm’s Law Sprint #4',
          'Ohm’s Law Sprint #5',
          'Parallel Resistors #1',
          'Parallel Resistors #2',
          'Parallel Resistors #3',
          'Parallel Resistors #4',
          'Parallel Resistors #5',
          'Electric Flux & Gauss #1',
          'Electric Flux & Gauss #2',
          'Electric Flux & Gauss #3',
          'Electric Flux & Gauss #4',
          'Full Physics Grand Drill',
        ],
    };

    final tests = <MockTestMeta>[];
    for (int i = 0; i < totalTests; i++) {
      final start = i * perTest;
      if (start + perTest > all.length) break;
      tests.add(
        MockTestMeta(
          id: 'mock_${subject.code}_${i + 1}',
          subject: subject,
          testNumber: i + 1,
          title: '${subject.label} Mock Test #${i + 1}',
          focus: focuses[i % focuses.length],
          questions: all.sublist(start, start + perTest),
          durationMinutes: 20,
        ),
      );
    }
    _mockTestsCache[subject] = tests;
    return tests;
  }

  /// Creates a balanced 30-question Full PCB Grand Mock Test (10 Bio + 10 Chem + 10 Phy).
  Future<MockTestMeta> buildFullPcbMockTest() async {
    final b = await loadQuestions(BioSubject.biology);
    final c = await loadQuestions(BioSubject.chemistry);
    final p = await loadQuestions(BioSubject.physics);
    final combined = [
      ...b.take(10),
      ...c.take(10),
      ...p.take(10),
    ];
    return MockTestMeta(
      id: 'mock_full_pcb',
      subject: BioSubject.biology,
      testNumber: 0,
      title: 'Full PCB Grand Mock Exam',
      focus: '10 Biology · 10 Chemistry · 10 Physics',
      questions: combined,
      durationMinutes: 30,
    );
  }

  /// Builds a deterministic, duplicate-free OMR exam bank for Set 01..10.
  /// [subject] == null means Combined PCB (balanced Bio + Chem + Phy).
  Future<List<BioQuestion>> buildOmrQuestions({
    required BioSubject? subject,
    required int setNumber, // 1..10
    required int questionCount, // 20, 40, or 60
    required String difficultyFilter, // easy, medium, hard, mixed
  }) async {
    final safeSet = setNumber.clamp(1, 10);
    List<BioQuestion> pool;

    if (subject == null) {
      final b = await loadQuestions(BioSubject.biology);
      final c = await loadQuestions(BioSubject.chemistry);
      final p = await loadQuestions(BioSubject.physics);
      final start = (safeSet - 1) * 20;
      pool = [
        ...b.skip(start % b.length).take(20),
        ...c.skip(start % c.length).take(20),
        ...p.skip(start % p.length).take(20),
      ];
    } else {
      final all = await loadQuestions(subject);
      // 10 disjoint sets of 40 unique Qs each = 400 unique Qs per subject
      final start = (safeSet - 1) * 40;
      final primary = all.skip(start).take(40).toList();
      final overflow = all
          .where((q) => !primary.any((p) => p.id == q.id))
          .toList();
      pool = [...primary, ...overflow];
    }

    // Apply difficulty ordering/filtering without duplicating or fabricating Qs
    List<BioQuestion> filtered;
    if (difficultyFilter == 'easy') {
      filtered = pool.where((q) => q.difficulty == Difficulty.easy).toList();
    } else if (difficultyFilter == 'medium' || difficultyFilter == 'hard') {
      filtered = pool.where((q) => q.difficulty == Difficulty.medium).toList();
    } else {
      filtered = pool;
    }

    final seen = <String>{};
    final result = <BioQuestion>[];
    for (final q in [...filtered, ...pool]) {
      if (seen.add(q.id)) {
        result.add(q);
      }
      if (result.length >= questionCount) break;
    }
    return result;
  }
}
