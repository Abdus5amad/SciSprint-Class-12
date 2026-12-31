import 'package:material_ui/material_ui.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class TopicQuizWidget extends StatefulWidget {
  final List<BioQuestion> questions;
  final AppState appState;

  const TopicQuizWidget({
    super.key,
    required this.questions,
    required this.appState,
  });

  @override
  State<TopicQuizWidget> createState() => _TopicQuizWidgetState();
}

class _TopicQuizWidgetState extends State<TopicQuizWidget> {
  final Map<String, int> _selectedOptions = {};
  final Map<String, bool> _revealedAnswers = {};
  final Map<String, bool> _selfGraded = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      children: widget.questions.asMap().entries.map((entry) {
        final idx = entry.key;
        final q = entry.value;
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: _buildQuestionCard(context, idx + 1, q),
        );
      }).toList(),
    );
  }

  Widget _buildQuestionCard(
      BuildContext context, int number, BioQuestion q) {
    final isBookmarked = widget.appState.savedQuestionIds.contains(q.id);
    final selectedIdx = _selectedOptions[q.id];
    final revealed = _revealedAnswers[q.id] ?? false;
    final graded = _selfGraded[q.id];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: BioColors.primary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Q$number · ${q.typeLabel}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: BioColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: (q.difficulty == Difficulty.easy
                            ? BioColors.accentTeal
                            : BioColors.accentAmber)
                        .withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    q.difficultyLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: q.difficulty == Difficulty.easy
                          ? BioColors.accentTeal
                          : BioColors.accentAmber,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  iconSize: 20,
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Save question',
                  onPressed: () {
                    widget.appState.toggleQuestionBookmark(q.id);
                    setState(() {});
                  },
                  icon: Icon(
                    isBookmarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isBookmarked ? BioColors.primary : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              q.prompt,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            if (q.type == QuestionType.mcq && q.options.isNotEmpty) ...[
              ...q.options.asMap().entries.map((optEntry) {
                final optIdx = optEntry.key;
                final optText = optEntry.value;
                final isSelected = selectedIdx == optIdx;
                final isCorrect = optIdx == q.correctIndex;
                final hasAnswered = selectedIdx != null;

                Color borderColor = Theme.of(context).brightness == Brightness.dark
                    ? BioColors.borderDark
                    : BioColors.borderLight;
                Color bgColor = Colors.transparent;
                IconData? trailingIcon;

                if (hasAnswered) {
                  if (isCorrect) {
                    borderColor = BioColors.primary;
                    bgColor = BioColors.primary.withValues(alpha: 0.12);
                    trailingIcon = Icons.check_circle_rounded;
                  } else if (isSelected && !isCorrect) {
                    borderColor = BioColors.accentCoral;
                    bgColor = BioColors.accentCoral.withValues(alpha: 0.10);
                    trailingIcon = Icons.cancel_rounded;
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: hasAnswered
                        ? null
                        : () {
                            setState(() {
                              _selectedOptions[q.id] = optIdx;
                            });
                            widget.appState.recordQuestionAttempt(
                              questionId: q.id,
                              isCorrect: optIdx == q.correctIndex,
                            );
                          },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 11),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: borderColor, width: 1.2),
                      ),
                      child: Row(
                        children: [
                          Text(
                            '${String.fromCharCode(65 + optIdx)}. ',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: hasAnswered && isCorrect
                                  ? BioColors.primary
                                  : hasAnswered && isSelected
                                      ? BioColors.accentCoral
                                      : null,
                            ),
                          ),
                          Expanded(child: Text(optText)),
                          if (trailingIcon != null)
                            Icon(
                              trailingIcon,
                              size: 20,
                              color: isCorrect
                                  ? BioColors.primary
                                  : BioColors.accentCoral,
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              if (selectedIdx != null) ...[
                const SizedBox(height: 6),
                _ExplanationBox(
                  isCorrect: selectedIdx == q.correctIndex,
                  answer: q.answer,
                  explanation: q.explanation,
                ),
              ],
            ] else ...[
              if (!revealed)
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() => _revealedAnswers[q.id] = true);
                  },
                  icon: const Icon(Icons.visibility_rounded, size: 18),
                  label: const Text('Show Answer & Explanation'),
                )
              else ...[
                _ExplanationBox(
                  isCorrect: graded ?? true,
                  answer: q.answer,
                  explanation: q.explanation,
                  neutral: graded == null,
                ),
                if (graded == null) ...[
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: () {
                          setState(() => _selfGraded[q.id] = true);
                          widget.appState.recordQuestionAttempt(
                            questionId: q.id,
                            isCorrect: true,
                          );
                        },
                        icon: const Icon(Icons.check_rounded, size: 18),
                        label: const Text('Got It'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() => _selfGraded[q.id] = false);
                          widget.appState.recordQuestionAttempt(
                            questionId: q.id,
                            isCorrect: false,
                          );
                        },
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Need Review'),
                      ),
                    ],
                  ),
                ],
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _ExplanationBox extends StatelessWidget {
  final bool isCorrect;
  final bool neutral;
  final String answer;
  final String explanation;

  const _ExplanationBox({
    required this.isCorrect,
    required this.answer,
    required this.explanation,
    this.neutral = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = neutral
        ? BioColors.primary
        : (isCorrect ? BioColors.primary : BioColors.accentCoral);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            neutral
                ? 'Model Answer'
                : (isCorrect ? 'Correct! ✓' : 'Not quite — Review this'),
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            answer,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            explanation,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 13,
                ),
          ),
        ],
      ),
    );
  }
}
