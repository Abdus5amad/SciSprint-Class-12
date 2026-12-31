import 'package:material_ui/material_ui.dart';
import '../models/bio_models.dart';
import '../theme/app_theme.dart';

class SubjectSelectorBar extends StatelessWidget {
  final BioSubject selected;
  final ValueChanged<BioSubject> onChanged;

  const SubjectSelectorBar({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark
            ? BioColors.surfaceElevatedDark
            : BioColors.surfaceSubtleLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? BioColors.borderDark : BioColors.borderLight,
        ),
      ),
      child: Row(
        children: BioSubject.values.map((subj) {
          final active = subj == selected;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(subj),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: active ? subj.color : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: subj.color.withValues(alpha: 0.28),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      subj.icon,
                      size: 16,
                      color: active
                          ? Colors.white
                          : (isDark
                              ? BioColors.textSecondaryDark
                              : BioColors.textSecondaryLight),
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        subj.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight:
                              active ? FontWeight.w800 : FontWeight.w600,
                          color: active
                              ? Colors.white
                              : (isDark
                                  ? BioColors.textSecondaryDark
                                  : BioColors.textSecondaryLight),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
