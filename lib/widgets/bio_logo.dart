import 'package:material_ui/material_ui.dart';

class BioLogo extends StatelessWidget {
  final double size;
  final bool showBorder;

  const BioLogo({
    super.key,
    this.size = 64,
    this.showBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.24),
        border: showBorder
            ? Border.all(color: Colors.white.withValues(alpha: 0.35), width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16A36A).withValues(alpha: 0.25),
            blurRadius: size * 0.25,
            offset: Offset(0, size * 0.08),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.24),
        child: Image.asset(
          'assets/images/biosprint_logo.png',
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: const Color(0xFF16A36A),
            child: Icon(
              Icons.eco_rounded,
              color: Colors.white,
              size: size * 0.55,
            ),
          ),
        ),
      ),
    );
  }
}
