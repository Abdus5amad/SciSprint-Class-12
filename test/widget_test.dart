import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:biosprint/data/biology_chapters.dart';
import 'package:biosprint/data/exam_booster_data.dart';
import 'package:biosprint/data/exam_tools_data.dart';
import 'package:biosprint/models/bio_models.dart';

void main() {
  test('Class 12 PCB catalogue contains zero Class 10 leakage', () {
    final c10Ids = {'ch05', 'ch06', 'ch07', 'ch08', 'ch13'};
    for (final ch in allPcbChapters) {
      expect(c10Ids.contains(ch.id), false,
          reason: 'Class 10 chapter ${ch.id} leaked into Class 12 catalogue');
      expect(ch.isFoundation, false);
    }

    // Verify rationalised NCERT Class 12 Biology chapter numbering
    final molBasis = findChapterById('bio12_ch04');
    expect(molBasis, isNotNull);
    expect(molBasis!.ncertNumber, 5,
        reason: 'Molecular Basis of Inheritance must be NCERT Class 12 Ch 5');

    // Scan lib/ and pubspec.yaml for any stray "Class 10" references
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is File && entity.path.endsWith('.dart')) {
        final content = entity.readAsStringSync().toLowerCase();
        expect(content.contains('class 10'), false,
            reason: 'Stray "Class 10" reference found in ${entity.path}');
      }
    }
    expect(
      File('pubspec.yaml').readAsStringSync().toLowerCase().contains('class 10'),
      false,
      reason: 'Stray "Class 10" reference found in pubspec.yaml',
    );

    // Verify PYQ & Exam Bank contains zero Class 10 questions
    final forbiddenKeywords = ['saliva', 'reflex arc', 'ventricles', 'iodised salt'];
    for (final qa in examBoosterQAs) {
      final combined = '${qa.question} ${qa.answer} ${qa.chapterTitle}'.toLowerCase();
      for (final kw in forbiddenKeywords) {
        expect(combined.contains(kw), false,
            reason: 'Class 10 keyword "$kw" found in Class 12 PYQ & Exam Bank: ${qa.question}');
      }
    }

    // Ensure every subject is represented in PYQ, Differences, Formulas, and Memory Tricks
    for (final subj in BioSubject.values) {
      expect(chaptersForSubject(subj).isNotEmpty, true);
      expect(examBoosterQAs.any((q) => q.subject == subj), true,
          reason: 'Missing ExamQA for ${subj.label}');
      expect(importantDifferences.any((d) => d.subject == subj), true,
          reason: 'Missing DifferencePair for ${subj.label}');
      expect(formulaBankItems.any((f) => f.subject == subj), true,
          reason: 'Missing FormulaItem for ${subj.label}');
      expect(memoryTricksItems.any((m) => m.subject == subj), true,
          reason: 'Missing MemoryTrickItem for ${subj.label}');
    }
  });

  test('Unified PCB curriculum has unique IDs and valid topics across all subjects', () {
    final topicIds = <String>{};
    final questionIds = <String>{};
    final flashcardIds = <String>{};

    for (final ch in allPcbChapters) {
      expect(ch.topics.isNotEmpty, true, reason: '${ch.title} has no topics');
      for (final t in ch.topics) {
        expect(topicIds.add(t.id), true, reason: 'Duplicate topic ID: ${t.id}');
        expect(t.subject, ch.subject);
        expect(t.questions.isNotEmpty, true, reason: '${t.title} has no questions');
        expect(t.flashcards.isNotEmpty, true, reason: '${t.title} has no flashcards');
        for (final q in t.questions) {
          expect(questionIds.add(q.id), true, reason: 'Duplicate question ID: ${q.id}');
          expect(q.subject, ch.subject);
          expect(q.explanation.isNotEmpty, true);
        }
        for (final fc in t.flashcards) {
          expect(flashcardIds.add(fc.id), true, reason: 'Duplicate flashcard ID: ${fc.id}');
          expect(fc.subject, ch.subject);
        }
      }
    }
  });

  test('Offline mock test banks contain 400 unique questions per subject (1,200 total)', () {
    for (final subj in BioSubject.values) {
      final file = File('assets/data/mock_${subj.code}.json');
      expect(file.existsSync(), true, reason: 'Missing ${file.path}');
      final raw = jsonDecode(file.readAsStringSync()) as List<dynamic>;
      expect(raw.length, 400, reason: '${subj.label} must have 400 questions');

      final ids = <String>{};
      final prompts = <String>{};
      for (final item in raw) {
        final m = item as Map<String, dynamic>;
        final q = BioQuestion.fromJson(m, subject: subj);
        expect(ids.add(q.id), true, reason: 'Dup ID ${q.id}');
        expect(prompts.add(q.prompt.trim().toLowerCase()), true,
            reason: 'Dup prompt in ${subj.label}: ${q.prompt}');
        expect(q.options.length, 4);
        expect(q.options.toSet().length, 4);
        expect(q.correctIndex, inInclusiveRange(0, 3));
        expect(q.explanation.isNotEmpty, true);
      }
    }
  });
}
