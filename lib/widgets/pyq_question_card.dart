import 'package:material_ui/material_ui.dart';
import '../data/pyq_board_repository.dart';
import '../theme/app_theme.dart';
import 'tactile_components.dart';

/// Single reusable PYQ & Board Practice question card used across both
/// Practice Mode (instant feedback + explanation) and Board Exam Mode
/// (answer hidden until submission + mark for review).
class PyqQuestionCard extends StatelessWidget {
  final PyqBoardItem item;
  final int displayNumber;
  final Color accent;
  final int? selectedOption;
  final bool showExplanation;
  final bool examMode;
  final bool isBookmarked;
  final bool isMarkedForReview;
  final ValueChanged<int> onSelectOption;
  final VoidCallback onToggleBookmark;
  final VoidCallback? onToggleExplanation;
  final VoidCallback? onToggleReview;
  final VoidCallback? onNextQuestion;

  const PyqQuestionCard({
    super.key,
    required this.item,
    required this.displayNumber,
    required this.accent,
    required this.selectedOption,
    required this.showExplanation,
    required this.isBookmarked,
    required this.onSelectOption,
    required this.onToggleBookmark,
    this.examMode = false,
    this.isMarkedForReview = false,
    this.onToggleExplanation,
    this.onToggleReview,
    this.onNextQuestion,
  });

  Color _diffColor(String d) => switch (d) {
        'Easy' => BioColors.primary,
        'Hard' => BioColors.error,
        _ => BioColors.warning,
      };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dc = _diffColor(item.difficulty);
    final isRevealed = !examMode && showExplanation;
    final isExactPyq = item.sourceType == 'EXACT_PYQ';
    final sourceBadgeColor = isExactPyq ? BioColors.primary : accent;

    Color cardBorder = isDark ? BioColors.borderDark : BioColors.borderLight;
    if (!examMode && selectedOption != null) {
      cardBorder = selectedOption == item.correctIndex
          ? BioColors.primary.withValues(alpha: 0.65)
          : BioColors.error.withValues(alpha: 0.65);
    } else if (examMode && isMarkedForReview) {
      cardBorder = BioColors.warning.withValues(alpha: 0.7);
    } else if (examMode && selectedOption != null) {
      cardBorder = accent.withValues(alpha: 0.55);
    }

    return RepaintBoundary(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? BioColors.surfaceDark : BioColors.surfaceLight,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: cardBorder, width: 1.1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top metadata row: Q01 | DIFFICULTY | SOURCE | BOOKMARK
            Row(
              children: [
                _Badge(
                  text: 'Q${displayNumber.toString().padLeft(2, '0')}',
                  color: accent,
                  tabular: true,
                ),
                const SizedBox(width: 6),
                _Badge(
                  text: item.difficulty.toUpperCase(),
                  color: dc,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: _Badge(
                    text: isExactPyq
                        ? (item.boardYear != null
                            ? 'VERIFIED PYQ · ${item.boardYear}'
                            : 'VERIFIED PYQ')
                        : (item.sourceType == 'NCERT_PRACTICE'
                            ? 'NCERT PRACTICE'
                            : 'BOARD PRACTICE'),
                    color: sourceBadgeColor,
                    outlined: !isExactPyq,
                  ),
                ),
                const Spacer(),
                if (examMode && onToggleReview != null)
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.only(right: 6),
                    constraints: const BoxConstraints(),
                    tooltip: isMarkedForReview
                        ? 'Unmark review'
                        : 'Mark for review',
                    onPressed: onToggleReview,
                    icon: Icon(
                      isMarkedForReview
                          ? Icons.flag_rounded
                          : Icons.flag_outlined,
                      size: 19,
                      color: isMarkedForReview ? BioColors.warning : null,
                    ),
                  ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  tooltip: isBookmarked ? 'Remove bookmark' : 'Save question',
                  onPressed: onToggleBookmark,
                  icon: Icon(
                    isBookmarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isBookmarked ? accent : null,
                    size: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Chapter & Topic row
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  item.chapterLabel,
                  style: TextStyle(
                    fontSize: 11.2,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
                if (item.topic.isNotEmpty)
                  Text(
                    '• ${item.topic}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? BioColors.textSecondaryDark
                          : BioColors.textSecondaryLight,
                    ),
                  ),
                if (item.questionType != 'MCQ')
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                    decoration: BoxDecoration(
                      color: isDark
                          ? BioColors.surfaceElevatedDark
                          : const Color(0xFFECEFF1),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      item.questionType,
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w800,
                        color: isDark
                            ? BioColors.textSecondaryDark
                            : BioColors.textSecondaryLight,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              item.question,
              style: const TextStyle(
                fontSize: 14.8,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            // Four Answer Options
            ...List.generate(item.options.length, (oi) {
              final letter = String.fromCharCode(65 + oi);
              final isCorrect = oi == item.correctIndex;
              final isPicked = selectedOption == oi;

              Color bg = isDark
                  ? BioColors.surfaceElevatedDark
                  : const Color(0xFFF3F4F6);
              Color borderCol =
                  isDark ? BioColors.borderDark : BioColors.borderLight;
              double borderWidth = 0.9;
              Color labelCol =
                  isDark ? Colors.white : BioColors.textPrimaryLight;
              Color badgeBg = accent.withValues(alpha: 0.14);
              Color badgeText = accent;

              if (examMode) {
                if (isPicked) {
                  bg = accent.withValues(alpha: 0.18);
                  borderCol = accent;
                  borderWidth = 1.4;
                  labelCol = isDark ? Colors.white : BioColors.textPrimaryLight;
                  badgeBg = accent;
                  badgeText = Colors.black;
                }
              } else {
                if (isRevealed && isCorrect) {
                  bg = BioColors.primary.withValues(alpha: 0.16);
                  borderCol = BioColors.primary;
                  borderWidth = 1.4;
                  labelCol = BioColors.primary;
                  badgeBg = BioColors.primary;
                  badgeText = Colors.black;
                } else if (isPicked && !isCorrect) {
                  bg = BioColors.error.withValues(alpha: 0.16);
                  borderCol = BioColors.error;
                  borderWidth = 1.4;
                  labelCol = BioColors.error;
                  badgeBg = BioColors.error;
                  badgeText = Colors.black;
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 7.5),
                child: TactileScale(
                  onTap: () => onSelectOption(oi),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 11, vertical: 10.5),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: borderCol, width: borderWidth),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: badgeBg,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            letter,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w900,
                              color: badgeText,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            item.options[oi],
                            style: TextStyle(
                              fontSize: 13.4,
                              fontWeight: (isRevealed && isCorrect) || isPicked
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: labelCol,
                            ),
                          ),
                        ),
                        if (!examMode && isRevealed && isCorrect)
                          const Icon(
                            Icons.check_circle_rounded,
                            color: BioColors.primary,
                            size: 18,
                          )
                        else if (!examMode && isPicked && !isCorrect)
                          const Icon(
                            Icons.cancel_rounded,
                            color: BioColors.error,
                            size: 18,
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            // Practice Mode Footer: Explanation toggle + Next button
            if (!examMode) ...[
              Row(
                children: [
                  if (onToggleExplanation != null)
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        visualDensity: VisualDensity.compact,
                        foregroundColor: accent,
                      ),
                      onPressed: onToggleExplanation,
                      icon: Icon(
                        isRevealed
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.lightbulb_outline_rounded,
                        size: 18,
                      ),
                      label: Text(
                        isRevealed ? 'Hide Explanation' : 'Show Explanation',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  const Spacer(),
                  if (selectedOption != null && onNextQuestion != null)
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        visualDensity: VisualDensity.compact,
                        backgroundColor: accent.withValues(alpha: 0.14),
                        foregroundColor: accent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: onNextQuestion,
                      icon: const Icon(Icons.arrow_downward_rounded, size: 15),
                      label: const Text(
                        'Next Q',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                ],
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                child: isRevealed
                    ? _ExplanationPanel(item: item, isDark: isDark)
                    : const SizedBox.shrink(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ExplanationPanel extends StatelessWidget {
  final PyqBoardItem item;
  final bool isDark;

  const _ExplanationPanel({required this.item, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF101915) : const Color(0xFFECFDF5),
        borderRadius: BorderRadius.circular(14),
        border: Border(
          left: const BorderSide(color: BioColors.primary, width: 4),
          top: BorderSide(color: BioColors.primary.withValues(alpha: 0.25)),
          right: BorderSide(color: BioColors.primary.withValues(alpha: 0.25)),
          bottom: BorderSide(color: BioColors.primary.withValues(alpha: 0.25)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.verified_rounded,
                color: BioColors.primary,
                size: 16,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Answer: ${String.fromCharCode(65 + item.correctIndex)} · ${item.correctOption}',
                  style: const TextStyle(
                    color: BioColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'EXPLANATION',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.7,
              color: BioColors.textSecondaryDark,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.explanation,
            style: TextStyle(
              fontSize: 13,
              height: 1.45,
              color: isDark ? Colors.white : BioColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              const Icon(
                Icons.menu_book_rounded,
                size: 13,
                color: BioColors.textSecondaryDark,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  'NCERT Ref: ${item.ncertRef}',
                  style: const TextStyle(
                    fontSize: 10.8,
                    fontWeight: FontWeight.w700,
                    color: BioColors.textSecondaryDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              color: BioColors.warning.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.tips_and_updates_rounded,
                  color: BioColors.warning,
                  size: 14,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    item.boardTip,
                    style: const TextStyle(
                      fontSize: 11.4,
                      fontWeight: FontWeight.w600,
                      color: BioColors.warning,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color color;
  final bool tabular;
  final bool outlined;

  const _Badge({
    required this.text,
    required this.color,
    this.tabular = false,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: outlined ? Colors.transparent : color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(7),
        border: outlined
            ? Border.all(color: color.withValues(alpha: 0.45), width: 0.9)
            : null,
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 9.8,
          fontWeight: FontWeight.w900,
          color: color,
          fontFeatures:
              tabular ? const [FontFeature.tabularFigures()] : const [],
        ),
      ),
    );
  }
}
