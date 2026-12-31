import 'package:flutter_test/flutter_test.dart';
import 'package:biosprint/data/biology_chapters.dart';

void main() {
  test('All NCERT Class 10 Biology chapters have valid topics, questions, and unique IDs', () {
    expect(allBiologyChapters.length, 5);

    final topicIds = <String>{};
    final questionIds = <String>{};
    final flashcardIds = <String>{};

    for (final ch in allBiologyChapters) {
      expect(ch.topics.isNotEmpty, true, reason: '${ch.title} has no topics');
      for (final t in ch.topics) {
        expect(topicIds.add(t.id), true, reason: 'Duplicate topic ID: ${t.id}');
        expect(
          t.questions.length,
          inInclusiveRange(4, 5),
          reason: '${t.title} must have 4-5 questions',
        );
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
}
