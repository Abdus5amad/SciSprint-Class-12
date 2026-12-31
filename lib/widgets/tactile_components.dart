import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'scientific_term_highlighter.dart';

/// Tactile press scale micro-interaction (scale 0.97, 140ms ease-out).
class TactileScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final BorderRadius? borderRadius;

  const TactileScale({
    super.key,
    required this.child,
    this.onTap,
    this.borderRadius,
  });

  @override
  State<TactileScale> createState() => _TactileScaleState();
}

class _TactileScaleState extends State<TactileScale> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    if (widget.onTap == null) return widget.child;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

/// Renders natural handwritten print-style notebook text using the **Kalam**
/// font where EVERY wrapped line sits precisely on its own ruled horizontal
/// blue line computed from real [TextPainter.computeLineMetrics] baselines.
class NotebookRuledText extends StatelessWidget {
  final String text;
  final double fontSize;
  final double lineHeight;
  final Color color;
  final FontWeight fontWeight;
  final bool highlightTerms;

  const NotebookRuledText({
    super.key,
    required this.text,
    this.fontSize = 16.0,
    this.lineHeight = 1.75,
    this.color = NotebookPaperTokens.inkCharcoal,
    this.fontWeight = FontWeight.w400,
    this.highlightTerms = true,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = TextStyle(
      fontFamily: NotebookPaperTokens.handwritingFamily,
      fontSize: fontSize,
      height: lineHeight,
      fontWeight: fontWeight,
      color: color,
    );

    final span = highlightTerms
        ? ScientificTermHighlighter.annotate(text, baseStyle: baseStyle)
        : TextSpan(text: text, style: baseStyle);

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.of(context).size.width - 48;

        return CustomPaint(
          painter: _BaselineRuledPainter(
            span: span,
            maxWidth: maxWidth,
            textScaler: MediaQuery.textScalerOf(context),
          ),
          child: Text.rich(span),
        );
      },
    );
  }
}

class _BaselineRuledPainter extends CustomPainter {
  final TextSpan span;
  final double maxWidth;
  final TextScaler textScaler;

  _BaselineRuledPainter({
    required this.span,
    required this.maxWidth,
    required this.textScaler,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final tp = TextPainter(
      text: span,
      textDirection: TextDirection.ltr,
      textScaler: textScaler,
    )..layout(maxWidth: size.width > 0 ? size.width : maxWidth);

    final paint = Paint()
      ..color = NotebookPaperTokens.ruledLine
      ..strokeWidth = 1.1;

    for (final metric in tp.computeLineMetrics()) {
      final y = metric.baseline + 4.0;
      if (y <= size.height + 2) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BaselineRuledPainter oldDelegate) {
    return oldDelegate.span != span ||
        oldDelegate.maxWidth != maxWidth ||
        oldDelegate.textScaler != textScaler;
  }
}

/// Hairline-bordered callout section card with coloured left accent bar.
class CalloutSectionCard extends StatelessWidget {
  final String badge;
  final String title;
  final Color accent;
  final Color? badgeBg;
  final List<Widget> children;

  const CalloutSectionCard({
    super.key,
    required this.badge,
    required this.title,
    required this.accent,
    this.badgeBg,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? BioColors.surfaceDark : BioColors.surfaceLight;
    final borderCol = isDark ? BioColors.borderDark : BioColors.borderLight;

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderCol),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(20),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 3.5),
                      decoration: BoxDecoration(
                        color: badgeBg ?? accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        badge,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.6,
                          color: accent,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 16.5,
                          ),
                    ),
                    const SizedBox(height: 10),
                    ...children,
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
