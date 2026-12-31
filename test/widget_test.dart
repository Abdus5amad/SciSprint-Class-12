import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:biosprint/data/biology_chapters.dart';
import 'package:biosprint/models/bio_models.dart';

void main() {
  test('Unified PCB curriculum has unique IDs and valid topics across all subjects', () {
    expect(allBiologyChapters.length, greaterThanOrEqualTo(9));
    expect(allChemistryChapters.length, greaterThanOrEqualTo(3));
    expect(allPhysicsChapters.length, greaterThanOrEqualTo(3));

    final topicIds = <String>{};
    final questionIds = <String>{};
    final flashcardIds = <String>{};

    for (final ch in allPcbChapters) {
      expect(ch.topics.isNotEmpty, true, reason: '${ch.title} has no topics');
      for (final t in ch.topics) {
        expect(topicIds.add(t.id), true, reason: 'Duplicate topic ID: ${t.id}');
        expect(t.questions.isNotEmpty, true, reason: '${t.title} has no questions');
        expect(t.flashcards.isNotEmpty, true, reason: '${t.title} has no flashcards');
        for (final q in t.questions) {
          expect(questionIds.add(q.id), true, reason: 'Duplicate question ID: ${q.id}');
          expect(q.explanation.isNotEmpty, true);
        }
        for (final fc in t.flashcards) {
          expect(flashcardIds.add(fc.id), true, reason: 'Duplicate flashcard ID: ${fc.id}');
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
