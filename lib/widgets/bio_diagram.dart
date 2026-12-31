import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/bio_models.dart';
import '../theme/app_theme.dart';

class BioDiagramCard extends StatelessWidget {
  final DiagramType type;
  final String caption;

  const BioDiagramCard({
    super.key,
    required this.type,
    required this.caption,
  });

  String get _title => switch (type) {
        DiagramType.photosynthesis => 'Photosynthesis in a Green Leaf',
        DiagramType.nutritionAmoeba => 'Nutrition in Amoeba (Phagocytosis)',
        DiagramType.humanDigestive => 'Human Digestive System',
        DiagramType.humanRespiratory => 'Human Respiratory System',
        DiagramType.humanHeart => 'Human Heart & Double Circulation',
        DiagramType.nephron => 'Structure of a Nephron',
        DiagramType.neuron => 'Structure of a Neuron',
        DiagramType.reflexArc => 'Reflex Arc Pathway',
        DiagramType.humanBrain => 'Human Brain (Major Regions)',
        DiagramType.flowerReproduction => 'Bisexual Flower Structure',
        DiagramType.maleReproductive => 'Human Male Reproductive System',
        DiagramType.femaleReproductive => 'Human Female Reproductive System',
        DiagramType.monohybridCross => 'Mendel’s Monohybrid Cross (TT × tt)',
        DiagramType.sexDetermination => 'Sex Determination in Humans (XX × XY)',
        DiagramType.foodChainPyramid => 'Energy Pyramid & 10% Law',
      };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
            child: Row(
              children: [
                const Icon(Icons.biotech_rounded,
                    size: 18, color: BioColors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                  ),
                ),
                IconButton(
                  tooltip: 'Zoom diagram',
                  onPressed: () => _openFullscreen(context),
                  icon: const Icon(Icons.zoom_in_rounded, size: 22),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => _openFullscreen(context),
            child: Container(
              width: double.infinity,
              height: 230,
              color: isDark ? const Color(0xFF13201B) : const Color(0xFFF2F7F4),
              child: InteractiveViewer(
                maxScale: 3.5,
                minScale: 0.9,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: CustomPaint(
                    size: const Size(340, 210),
                    painter: _BioDiagramPainter(type: type, isDark: isDark),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline_rounded,
                    size: 16, color: BioColors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    caption,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 12.5,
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

  void _openFullscreen(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(_title)),
          body: Column(
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  color: isDark
                      ? const Color(0xFF0E1713)
                      : const Color(0xFFF2F7F4),
                  child: InteractiveViewer(
                    maxScale: 5,
                    minScale: 0.8,
                    child: Center(
                      child: AspectRatio(
                        aspectRatio: 340 / 210,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: CustomPaint(
                            painter:
                                _BioDiagramPainter(type: type, isDark: isDark),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Pinch or drag to zoom · $caption',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BioDiagramPainter extends CustomPainter {
  final DiagramType type;
  final bool isDark;

  _BioDiagramPainter({required this.type, required this.isDark});

  Color get ink => isDark ? const Color(0xFFE7F2EC) : const Color(0xFF1F2937);
  Color get subInk => isDark ? const Color(0xFF9EB5A9) : const Color(0xFF4B5563);
  Color get lineColor => isDark ? const Color(0xFF5EE3AE) : const Color(0xFF0E7A4E);

  void _drawLabel(
    Canvas canvas,
    String text,
    Offset pos, {
    Offset? anchor,
    Color? color,
    double size = 9.5,
    TextAlign align = TextAlign.left,
    bool bold = true,
  }) {
    if (anchor != null) {
      final p = Paint()
        ..color = (color ?? subInk).withValues(alpha: 0.75)
        ..strokeWidth = 1.0;
      canvas.drawLine(anchor, pos, p);
      canvas.drawCircle(anchor, 2.2, Paint()..color = color ?? lineColor);
    }
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color ?? ink,
          fontSize: size,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          height: 1.15,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: align,
    )..layout();
    double dx = pos.dx;
    if (align == TextAlign.center) dx -= tp.width / 2;
    if (align == TextAlign.right) dx -= tp.width;
    tp.paint(canvas, Offset(dx, pos.dy - tp.height / 2));
  }

  void _arrow(Canvas canvas, Offset a, Offset b, Color c, {double width = 2}) {
    final paint = Paint()
      ..color = c
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(a, b, paint);
    final angle = math.atan2(b.dy - a.dy, b.dx - a.dx);
    const len = 6.5;
    final p1 = Offset(
      b.dx - len * math.cos(angle - 0.5),
      b.dy - len * math.sin(angle - 0.5),
    );
    final p2 = Offset(
      b.dx - len * math.cos(angle + 0.5),
      b.dy - len * math.sin(angle + 0.5),
    );
    canvas.drawLine(b, p1, paint);
    canvas.drawLine(b, p2, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 340.0;
    final sy = size.height / 210.0;
    canvas.save();
    canvas.scale(sx, sy);

    switch (type) {
      case DiagramType.photosynthesis:
        _drawPhotosynthesis(canvas);
      case DiagramType.nutritionAmoeba:
        _drawAmoeba(canvas);
      case DiagramType.humanDigestive:
        _drawDigestive(canvas);
      case DiagramType.humanRespiratory:
        _drawRespiratory(canvas);
      case DiagramType.humanHeart:
        _drawHeart(canvas);
      case DiagramType.nephron:
        _drawNephron(canvas);
      case DiagramType.neuron:
        _drawNeuron(canvas);
      case DiagramType.reflexArc:
        _drawReflexArc(canvas);
      case DiagramType.humanBrain:
        _drawBrain(canvas);
      case DiagramType.flowerReproduction:
        _drawFlower(canvas);
      case DiagramType.maleReproductive:
        _drawMaleReproductive(canvas);
      case DiagramType.femaleReproductive:
        _drawFemaleReproductive(canvas);
      case DiagramType.monohybridCross:
        _drawMonohybrid(canvas);
      case DiagramType.sexDetermination:
        _drawSexDetermination(canvas);
      case DiagramType.foodChainPyramid:
        _drawFoodPyramid(canvas);
    }

    canvas.restore();
  }

  void _drawPhotosynthesis(Canvas canvas) {
    // Sun
    canvas.drawCircle(
      const Offset(52, 42),
      20,
      Paint()..color = const Color(0xFFF59E0B),
    );
    for (int i = 0; i < 8; i++) {
      final a = i * math.pi / 4;
      canvas.drawLine(
        Offset(52 + 24 * math.cos(a), 42 + 24 * math.sin(a)),
        Offset(52 + 31 * math.cos(a), 42 + 31 * math.sin(a)),
        Paint()
          ..color = const Color(0xFFF59E0B)
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round,
      );
    }
    _drawLabel(canvas, 'Sunlight', const Offset(52, 80),
        align: TextAlign.center, color: const Color(0xFFD97706));

    // Leaf
    final leaf = Path()
      ..moveTo(105, 130)
      ..quadraticBezierTo(175, 45, 255, 92)
      ..quadraticBezierTo(215, 168, 105, 130);
    canvas.drawPath(leaf, Paint()..color = const Color(0xFF16A36A));
    canvas.drawPath(
      leaf,
      Paint()
        ..color = const Color(0xFF0E7A4E)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    // Midrib
    canvas.drawLine(
      const Offset(105, 130),
      const Offset(240, 96),
      Paint()
        ..color = const Color(0xFFA7F3D0)
        ..strokeWidth = 2,
    );
    // Arrows
    _arrow(canvas, const Offset(82, 56), const Offset(138, 88),
        const Color(0xFFF59E0B));
    _arrow(canvas, const Offset(125, 175), const Offset(155, 142),
        const Color(0xFF2563EB));
    _arrow(canvas, const Offset(270, 56), const Offset(228, 76),
        const Color(0xFF6B7280));
    _arrow(canvas, const Offset(236, 128), const Offset(278, 152),
        const Color(0xFF0D9488));

    _drawLabel(canvas, 'H₂O + Minerals\n(from roots)', const Offset(95, 185),
        align: TextAlign.center, color: const Color(0xFF2563EB));
    _drawLabel(canvas, 'CO₂ (via stomata)', const Offset(275, 42),
        align: TextAlign.center);
    _drawLabel(canvas, 'O₂ released', const Offset(290, 162),
        align: TextAlign.center, color: const Color(0xFF0D9488));
    _drawLabel(canvas, 'Chlorophyll\n(in leaf)', const Offset(180, 105),
        align: TextAlign.center, color: Colors.white, size: 8.5);
    _drawLabel(canvas, '6CO₂ + 12H₂O → C₆H₁₂O₆ + 6O₂ + 6H₂O',
        const Offset(170, 198),
        align: TextAlign.center, size: 9, color: lineColor);
  }

  void _drawAmoeba(Canvas canvas) {
    final stages = [
      (52.0, '1. Approach'),
      (132.0, '2. Engulf'),
      (212.0, '3. Vacuole'),
      (290.0, '4. Digest'),
    ];
    for (int i = 0; i < stages.length; i++) {
      final (cx, title) = stages[i];
      const cy = 96.0;
      // Amoeba body
      final p = Paint()..color = const Color(0xFF16A36A).withValues(alpha: 0.28);
      final stroke = Paint()
        ..color = const Color(0xFF16A36A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawOval(Rect.fromCenter(center: Offset(cx, cy), width: 58, height: 48), p);
      canvas.drawOval(Rect.fromCenter(center: Offset(cx, cy), width: 58, height: 48), stroke);
      // Nucleus
      canvas.drawCircle(Offset(cx - 8, cy - 6), 6, Paint()..color = const Color(0xFF7C3AED));
      // Food particle
      if (i == 0) {
        canvas.drawCircle(Offset(cx + 34, cy + 4), 5, Paint()..color = const Color(0xFFF59E0B));
      } else if (i == 1) {
        canvas.drawCircle(Offset(cx + 22, cy + 4), 5, Paint()..color = const Color(0xFFF59E0B));
        canvas.drawArc(
          Rect.fromCenter(center: Offset(cx + 24, cy + 4), width: 20, height: 22),
          -1.2,
          2.4,
          false,
          Paint()
            ..color = const Color(0xFF0E7A4E)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      } else if (i == 2) {
        canvas.drawCircle(Offset(cx + 8, cy + 8), 10,
            Paint()..color = const Color(0xFFF59E0B).withValues(alpha: 0.25));
        canvas.drawCircle(Offset(cx + 8, cy + 8), 5, Paint()..color = const Color(0xFFF59E0B));
      } else {
        canvas.drawCircle(Offset(cx + 8, cy + 8), 3, Paint()..color = const Color(0xFFF59E0B));
        canvas.drawCircle(Offset(cx + 15, cy + 3), 2, Paint()..color = const Color(0xFFF59E0B));
        canvas.drawCircle(Offset(cx + 2, cy + 14), 2, Paint()..color = const Color(0xFFF59E0B));
      }
      _drawLabel(canvas, title, Offset(cx, 148), align: TextAlign.center, size: 8.5);
      if (i < 3) {
        _arrow(canvas, Offset(cx + 32, 148), Offset(cx + 46, 148), subInk, width: 1.4);
      }
    }
    _drawLabel(canvas, 'Nucleus', const Offset(30, 48), anchor: const Offset(44, 90));
    _drawLabel(canvas, 'Pseudopodia', const Offset(132, 42),
        anchor: const Offset(152, 82), align: TextAlign.center);
    _drawLabel(canvas, 'Food Vacuole', const Offset(212, 42),
        anchor: const Offset(220, 102), align: TextAlign.center);
    _drawLabel(canvas, 'Digested nutrients\nabsorbed into cytoplasm',
        const Offset(170, 186), align: TextAlign.center, size: 9, color: lineColor);
  }

  void _drawDigestive(Canvas canvas) {
    // Mouth -> Oesophagus
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(152, 16, 16, 14), const Radius.circular(6)),
      Paint()..color = const Color(0xFFDC2626).withValues(alpha: 0.7),
    );
    canvas.drawLine(const Offset(160, 30), const Offset(160, 74),
        Paint()..color = const Color(0xFFEF4444)..strokeWidth = 7..strokeCap = StrokeCap.round);
    // Liver
    final liver = Path()
      ..moveTo(118, 72)
      ..quadraticBezierTo(155, 62, 155, 92)
      ..lineTo(120, 96)
      ..close();
    canvas.drawPath(liver, Paint()..color = const Color(0xFFB45309));
    // Gall bladder
    canvas.drawOval(const Rect.fromLTWH(132, 92, 12, 9), Paint()..color = const Color(0xFF16A36A));
    // Stomach
    canvas.drawOval(
      const Rect.fromLTWH(154, 70, 42, 34),
      Paint()..color = const Color(0xFFFB7185),
    );
    // Pancreas
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(142, 104, 48, 12), const Radius.circular(6)),
      Paint()..color = const Color(0xFFF59E0B),
    );
    // Large intestine frame
    final li = RRect.fromRectAndRadius(const Rect.fromLTWH(124, 122, 74, 56), const Radius.circular(14));
    canvas.drawRRect(li, Paint()..color = const Color(0xFF0D9488).withValues(alpha: 0.28));
    canvas.drawRRect(li, Paint()..color = const Color(0xFF0D9488)..style = PaintingStyle.stroke..strokeWidth = 8);
    // Small intestine coils
    final si = Paint()
      ..color = const Color(0xFFFDBA74)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(138, 136), const Offset(182, 136), si);
    canvas.drawLine(const Offset(138, 148), const Offset(182, 148), si);
    canvas.drawLine(const Offset(138, 160), const Offset(182, 160), si);
    // Rectum / Anus
    canvas.drawLine(const Offset(161, 178), const Offset(161, 196),
        Paint()..color = const Color(0xFF0D9488)..strokeWidth = 8);

    _drawLabel(canvas, 'Mouth', const Offset(62, 22), anchor: const Offset(152, 22), align: TextAlign.right);
    _drawLabel(canvas, 'Oesophagus', const Offset(96, 48), anchor: const Offset(158, 48), align: TextAlign.right);
    _drawLabel(canvas, 'Liver', const Offset(80, 78), anchor: const Offset(122, 78), align: TextAlign.right);
    _drawLabel(canvas, 'Gall bladder', const Offset(76, 102), anchor: const Offset(134, 97), align: TextAlign.right);
    _drawLabel(canvas, 'Large intestine', const Offset(94, 146), anchor: const Offset(124, 146), align: TextAlign.right);

    _drawLabel(canvas, 'Stomach (HCl,\nPepsin, Mucus)', const Offset(228, 76), anchor: const Offset(194, 84));
    _drawLabel(canvas, 'Pancreas', const Offset(228, 110), anchor: const Offset(188, 110));
    _drawLabel(canvas, 'Small intestine\n(Villi absorption)', const Offset(228, 150), anchor: const Offset(184, 150));
    _drawLabel(canvas, 'Anus / Rectum', const Offset(228, 188), anchor: const Offset(164, 188));
  }

  void _drawRespiratory(Canvas canvas) {
    // Trachea
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(161, 20, 18, 56), const Radius.circular(6)),
      Paint()..color = const Color(0xFF38BDF8),
    );
    for (double y = 28; y <= 68; y += 9) {
      canvas.drawLine(Offset(160, y), Offset(180, y),
          Paint()..color = const Color(0xFF0369A1)..strokeWidth = 2.2);
    }
    // Bronchi
    final bp = Paint()..color = const Color(0xFF38BDF8)..strokeWidth = 8..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(166, 76), const Offset(132, 105), bp);
    canvas.drawLine(const Offset(174, 76), const Offset(208, 105), bp);
    // Lungs
    final lp = Paint()..color = const Color(0xFFFB7185).withValues(alpha: 0.78);
    canvas.drawOval(const Rect.fromLTWH(92, 74, 62, 92), lp);
    canvas.drawOval(const Rect.fromLTWH(186, 74, 62, 92), lp);
    // Alveoli clusters
    for (final c in const [Offset(118, 116), Offset(128, 128), Offset(114, 134), Offset(214, 116), Offset(224, 128)]) {
      canvas.drawCircle(c, 6, Paint()..color = Colors.white.withValues(alpha: 0.85));
    }
    // Diaphragm
    final d = Path()
      ..moveTo(86, 174)
      ..quadraticBezierTo(170, 152, 254, 174);
    canvas.drawPath(d, Paint()..color = const Color(0xFFD97706)..style = PaintingStyle.stroke..strokeWidth = 5..strokeCap = StrokeCap.round);

    _drawLabel(canvas, 'Nasal passage', const Offset(92, 24), anchor: const Offset(162, 24), align: TextAlign.right);
    _drawLabel(canvas, 'Trachea +\nCartilage rings', const Offset(92, 54), anchor: const Offset(160, 50), align: TextAlign.right);
    _drawLabel(canvas, 'Bronchus', const Offset(76, 98), anchor: const Offset(130, 100), align: TextAlign.right);
    _drawLabel(canvas, 'Diaphragm', const Offset(170, 192), align: TextAlign.center, color: const Color(0xFFD97706));

    _drawLabel(canvas, 'Right / Left Lung', const Offset(260, 88), anchor: const Offset(240, 96));
    _drawLabel(canvas, 'Alveoli\n(gas exchange)', const Offset(260, 128), anchor: const Offset(228, 126));
  }

  void _drawHeart(Canvas canvas) {
    // Heart outline split into blue (right side of heart = viewer left) and red (left side = viewer right)
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(102, 52, 66, 56), const Radius.circular(18)),
      Paint()..color = const Color(0xFF3B82F6),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(102, 108, 66, 66), const Radius.circular(22)),
      Paint()..color = const Color(0xFF1D4ED8),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(172, 52, 66, 56), const Radius.circular(18)),
      Paint()..color = const Color(0xFFEF4444),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(172, 108, 66, 66), const Radius.circular(22)),
      Paint()..color = const Color(0xFFB91C1C),
    );
    // Septum
    canvas.drawLine(const Offset(170, 50), const Offset(170, 178),
        Paint()..color = Colors.white..strokeWidth = 4);

    // Vessels
    _arrow(canvas, const Offset(135, 22), const Offset(135, 52), const Color(0xFF2563EB), width: 4);
    _arrow(canvas, const Offset(205, 52), const Offset(205, 22), const Color(0xFFDC2626), width: 4);
    _arrow(canvas, const Offset(135, 96), const Offset(135, 124), Colors.white, width: 2);
    _arrow(canvas, const Offset(205, 96), const Offset(205, 124), Colors.white, width: 2);

    _drawLabel(canvas, 'RA', const Offset(135, 78), color: Colors.white, align: TextAlign.center, size: 12);
    _drawLabel(canvas, 'RV', const Offset(135, 142), color: Colors.white, align: TextAlign.center, size: 12);
    _drawLabel(canvas, 'LA', const Offset(205, 78), color: Colors.white, align: TextAlign.center, size: 12);
    _drawLabel(canvas, 'LV', const Offset(205, 142), color: Colors.white, align: TextAlign.center, size: 12);

    _drawLabel(canvas, 'Vena Cava\n(Deoxygenated)', const Offset(88, 28), anchor: const Offset(130, 32), align: TextAlign.right, color: const Color(0xFF2563EB));
    _drawLabel(canvas, 'Septum', const Offset(170, 194), align: TextAlign.center, size: 9);
    _drawLabel(canvas, 'Aorta\n(Oxygenated)', const Offset(252, 28), anchor: const Offset(210, 32), color: const Color(0xFFDC2626));
    _drawLabel(canvas, 'Pulmonary Artery\n→ To Lungs', const Offset(90, 138), anchor: const Offset(102, 138), align: TextAlign.right);
    _drawLabel(canvas, 'Pulmonary Vein\n← From Lungs', const Offset(248, 86), anchor: const Offset(238, 86));
    _drawLabel(canvas, 'Thick LV wall', const Offset(248, 150), anchor: const Offset(238, 150), color: const Color(0xFFB91C1C));
  }

  void _drawNephron(Canvas canvas) {
    // Bowman's capsule
    canvas.drawArc(
      const Rect.fromLTWH(48, 52, 56, 56),
      -math.pi * 0.7,
      math.pi * 1.4,
      false,
      Paint()
        ..color = const Color(0xFFF59E0B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6,
    );
    // Glomerulus tuft
    canvas.drawCircle(const Offset(76, 80), 16, Paint()..color = const Color(0xFFEF4444));
    // Tubule path
    final tube = Path()
      ..moveTo(104, 80)
      ..lineTo(132, 80)
      ..quadraticBezierTo(148, 80, 148, 108)
      ..lineTo(148, 162)
      ..quadraticBezierTo(164, 188, 180, 162)
      ..lineTo(180, 88)
      ..quadraticBezierTo(196, 68, 214, 86)
      ..lineTo(250, 86);
    canvas.drawPath(tube, Paint()..color = const Color(0xFFD97706)..style = PaintingStyle.stroke..strokeWidth = 6..strokeCap = StrokeCap.round);
    // Collecting duct
    canvas.drawLine(const Offset(250, 38), const Offset(250, 178),
        Paint()..color = const Color(0xFF0D9488)..strokeWidth = 10..strokeCap = StrokeCap.round);

    _drawLabel(canvas, 'Glomerulus\n(Filtration)', const Offset(72, 26), anchor: const Offset(76, 64), align: TextAlign.center, color: const Color(0xFFDC2626));
    _drawLabel(canvas, 'Bowman’s\ncapsule', const Offset(52, 134), anchor: const Offset(62, 104), align: TextAlign.center);
    _drawLabel(canvas, 'Tubular part\n(Selective reabsorption)', const Offset(164, 196), anchor: const Offset(164, 176), align: TextAlign.center, size: 8.5);
    _drawLabel(canvas, 'Collecting\nduct (Urine)', const Offset(276, 128), anchor: const Offset(255, 128));
  }

  void _drawNeuron(Canvas canvas) {
    // Cell body
    canvas.drawCircle(const Offset(88, 104), 26, Paint()..color = const Color(0xFF2563EB).withValues(alpha: 0.25));
    canvas.drawCircle(const Offset(88, 104), 26, Paint()..color = const Color(0xFF2563EB)..style = PaintingStyle.stroke..strokeWidth = 2.5);
    // Nucleus
    canvas.drawCircle(const Offset(88, 104), 9, Paint()..color = const Color(0xFF7C3AED));
    // Dendrites
    final dp = Paint()..color = const Color(0xFF2563EB)..strokeWidth = 2.4..strokeCap = StrokeCap.round;
    for (final d in const [Offset(44, 62), Offset(32, 96), Offset(40, 134), Offset(64, 146), Offset(72, 62)]) {
      canvas.drawLine(const Offset(72, 98), d, dp);
    }
    // Axon
    canvas.drawLine(const Offset(114, 104), const Offset(260, 104),
        Paint()..color = const Color(0xFF16A36A)..strokeWidth = 6);
    // Myelin sheaths
    for (double x = 132; x <= 228; x += 32) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(x, 96, 22, 16), const Radius.circular(6)),
        Paint()..color = const Color(0xFFF59E0B).withValues(alpha: 0.8),
      );
    }
    // Nerve endings
    for (final e in const [Offset(288, 76), Offset(296, 104), Offset(288, 132)]) {
      canvas.drawLine(const Offset(260, 104), e, dp);
      canvas.drawCircle(e, 3.5, Paint()..color = const Color(0xFFDC2626));
    }
    _arrow(canvas, const Offset(130, 136), const Offset(240, 136), lineColor);

    _drawLabel(canvas, 'Dendrite', const Offset(36, 42), anchor: const Offset(44, 62), align: TextAlign.center);
    _drawLabel(canvas, 'Cell Body\n(Cyton)', const Offset(88, 158), anchor: const Offset(88, 130), align: TextAlign.center);
    _drawLabel(canvas, 'Axon', const Offset(188, 72), anchor: const Offset(188, 96), align: TextAlign.center);
    _drawLabel(canvas, 'Nerve endings\n(→ Synapse)', const Offset(292, 158), anchor: const Offset(288, 132), align: TextAlign.center);
    _drawLabel(canvas, 'Direction of electrical impulse', const Offset(185, 150), align: TextAlign.center, size: 8.5, color: lineColor);
  }

  void _drawReflexArc(Canvas canvas) {
    final boxes = [
      (42.0, 96.0, 'Receptor\n(Skin)', const Color(0xFFF59E0B)),
      (118.0, 52.0, 'Sensory\nNeuron', const Color(0xFF2563EB)),
      (192.0, 96.0, 'Spinal Cord\n(Relay)', const Color(0xFF7C3AED)),
      (118.0, 144.0, 'Motor\nNeuron', const Color(0xFF16A36A)),
      (284.0, 96.0, 'Effector\n(Muscle)', const Color(0xFFDC2626)),
    ];
    for (final (cx, cy, label, color) in boxes) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, cy), width: 68, height: 42), const Radius.circular(12)),
        Paint()..color = color.withValues(alpha: 0.18),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, cy), width: 68, height: 42), const Radius.circular(12)),
        Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 2,
      );
      _drawLabel(canvas, label, Offset(cx, cy), align: TextAlign.center, size: 8.5, color: color);
    }
    _arrow(canvas, const Offset(62, 74), const Offset(86, 56), const Color(0xFF2563EB));
    _arrow(canvas, const Offset(152, 56), const Offset(174, 74), const Color(0xFF2563EB));
    _arrow(canvas, const Offset(174, 118), const Offset(152, 138), const Color(0xFF16A36A));
    _arrow(canvas, const Offset(152, 144), const Offset(250, 110), const Color(0xFF16A36A));
    _drawLabel(canvas, 'Stimulus: Hot pan → Immediate withdrawal (bypasses slow brain thinking)',
        const Offset(170, 192), align: TextAlign.center, size: 8.5, color: lineColor);
  }

  void _drawBrain(Canvas canvas) {
    // Cerebrum (Forebrain)
    canvas.drawOval(const Rect.fromLTWH(82, 28, 166, 98), Paint()..color = const Color(0xFF60A5FA).withValues(alpha: 0.78));
    // Midbrain
    canvas.drawOval(const Rect.fromLTWH(142, 98, 48, 30), Paint()..color = const Color(0xFFF59E0B));
    // Cerebellum (Hindbrain)
    canvas.drawOval(const Rect.fromLTWH(174, 116, 62, 46), Paint()..color = const Color(0xFF16A36A));
    // Pons & Medulla / Spinal cord
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(150, 122, 28, 66), const Radius.circular(10)),
      Paint()..color = const Color(0xFF7C3AED),
    );
    _drawLabel(canvas, 'Forebrain\n(Cerebrum — Thinking)', const Offset(165, 62), align: TextAlign.center, color: Colors.white, size: 9.5);
    _drawLabel(canvas, 'Midbrain', const Offset(62, 112), anchor: const Offset(142, 112), align: TextAlign.right);
    _drawLabel(canvas, 'Pons &\nMedulla', const Offset(76, 152), anchor: const Offset(150, 148), align: TextAlign.right);
    _drawLabel(canvas, 'Spinal cord', const Offset(86, 182), anchor: const Offset(150, 180), align: TextAlign.right);
    _drawLabel(canvas, 'Cerebellum\n(Balance & Posture)', const Offset(276, 140), anchor: const Offset(234, 140), align: TextAlign.center);
  }

  void _drawFlower(Canvas canvas) {
    // Petals
    canvas.drawOval(const Rect.fromLTWH(96, 36, 54, 88), Paint()..color = const Color(0xFFF472B6).withValues(alpha: 0.65));
    canvas.drawOval(const Rect.fromLTWH(190, 36, 54, 88), Paint()..color = const Color(0xFFF472B6).withValues(alpha: 0.65));
    // Sepals
    canvas.drawOval(const Rect.fromLTWH(112, 134, 48, 22), Paint()..color = const Color(0xFF16A36A));
    canvas.drawOval(const Rect.fromLTWH(180, 134, 48, 22), Paint()..color = const Color(0xFF16A36A));
    // Pistil (centre)
    canvas.drawOval(const Rect.fromLTWH(148, 108, 44, 46), Paint()..color = const Color(0xFF86EFAC));
    canvas.drawLine(const Offset(170, 56), const Offset(170, 108), Paint()..color = const Color(0xFF16A36A)..strokeWidth = 7);
    canvas.drawOval(const Rect.fromLTWH(156, 44, 28, 16), Paint()..color = const Color(0xFF15803D));
    // Ovules
    canvas.drawCircle(const Offset(164, 130), 6, Paint()..color = const Color(0xFFF59E0B));
    canvas.drawCircle(const Offset(176, 130), 6, Paint()..color = const Color(0xFFF59E0B));
    // Stamens
    for (final x in const [128.0, 212.0]) {
      canvas.drawLine(Offset(x, 128), Offset(x, 62), Paint()..color = const Color(0xFFCA8A04)..strokeWidth = 3);
      canvas.drawOval(Rect.fromCenter(center: Offset(x, 58), width: 16, height: 10), Paint()..color = const Color(0xFFEAB308));
    }
    _drawLabel(canvas, 'Stigma', const Offset(170, 28), anchor: const Offset(170, 44), align: TextAlign.center);
    _drawLabel(canvas, 'Anther\n(Pollen)', const Offset(62, 56), anchor: const Offset(120, 58), align: TextAlign.right);
    _drawLabel(canvas, 'Filament', const Offset(68, 92), anchor: const Offset(128, 92), align: TextAlign.right);
    _drawLabel(canvas, 'Sepal', const Offset(72, 146), anchor: const Offset(112, 146), align: TextAlign.right);
    _drawLabel(canvas, 'Petal', const Offset(276, 66), anchor: const Offset(240, 68));
    _drawLabel(canvas, 'Style', const Offset(260, 98), anchor: const Offset(174, 90));
    _drawLabel(canvas, 'Ovary → Fruit\nOvule → Seed', const Offset(270, 146), anchor: const Offset(192, 134));
  }

  void _drawMaleReproductive(Canvas canvas) {
    // Bladder
    canvas.drawOval(const Rect.fromLTWH(136, 32, 68, 46), Paint()..color = const Color(0xFFF59E0B).withValues(alpha: 0.45));
    // Prostate & seminal vesicle
    canvas.drawCircle(const Offset(170, 90), 14, Paint()..color = const Color(0xFF7C3AED).withValues(alpha: 0.7));
    canvas.drawOval(const Rect.fromLTWH(120, 74, 24, 14), Paint()..color = const Color(0xFF0D9488));
    // Urethra
    canvas.drawLine(const Offset(170, 78), const Offset(170, 168), Paint()..color = const Color(0xFF2563EB)..strokeWidth = 7..strokeCap = StrokeCap.round);
    // Vas deferens
    canvas.drawLine(const Offset(122, 154), const Offset(132, 82), Paint()..color = const Color(0xFFDC2626)..strokeWidth = 3.5);
    // Testes inside scrotum
    canvas.drawOval(const Rect.fromLTWH(106, 144, 34, 42), Paint()..color = const Color(0xFF16A36A).withValues(alpha: 0.25));
    canvas.drawOval(const Rect.fromLTWH(112, 152, 22, 28), Paint()..color = const Color(0xFF16A36A));

    _drawLabel(canvas, 'Urinary bladder', const Offset(228, 50), anchor: const Offset(202, 50));
    _drawLabel(canvas, 'Prostate gland', const Offset(228, 92), anchor: const Offset(184, 92));
    _drawLabel(canvas, 'Urethra\n(Urine + Sperm)', const Offset(228, 134), anchor: const Offset(174, 134));
    _drawLabel(canvas, 'Seminal vesicle', const Offset(86, 76), anchor: const Offset(120, 80), align: TextAlign.right);
    _drawLabel(canvas, 'Vas deferens', const Offset(82, 118), anchor: const Offset(126, 118), align: TextAlign.right);
    _drawLabel(canvas, 'Testis (in Scrotum)\nSperm + Testosterone', const Offset(76, 166), anchor: const Offset(108, 166), align: TextAlign.right);
  }

  void _drawFemaleReproductive(Canvas canvas) {
    // Uterus
    final u = Path()
      ..moveTo(136, 56)
      ..lineTo(204, 56)
      ..lineTo(186, 126)
      ..lineTo(154, 126)
      ..close();
    canvas.drawPath(u, Paint()..color = const Color(0xFFFB7185).withValues(alpha: 0.8));
    // Vagina
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(156, 126, 28, 52), const Radius.circular(6)),
        Paint()..color = const Color(0xFFF43F5E).withValues(alpha: 0.55));
    // Oviducts
    final op = Paint()..color = const Color(0xFFEC4899)..strokeWidth = 6..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(136, 62), const Offset(82, 74), op);
    canvas.drawLine(const Offset(204, 62), const Offset(258, 74), op);
    // Ovaries
    canvas.drawOval(const Rect.fromLTWH(64, 82, 30, 22), Paint()..color = const Color(0xFFF59E0B));
    canvas.drawOval(const Rect.fromLTWH(246, 82, 30, 22), Paint()..color = const Color(0xFFF59E0B));

    _drawLabel(canvas, 'Oviduct\n(Fertilisation site)', const Offset(82, 34), anchor: const Offset(106, 68), align: TextAlign.center);
    _drawLabel(canvas, 'Uterus\n(Implantation)', const Offset(170, 88), align: TextAlign.center, color: Colors.white, size: 9);
    _drawLabel(canvas, 'Ovary (Eggs +\nOestrogen)', const Offset(76, 128), anchor: const Offset(78, 104), align: TextAlign.center);
    _drawLabel(canvas, 'Cervix', const Offset(242, 126), anchor: const Offset(186, 126));
    _drawLabel(canvas, 'Vagina', const Offset(242, 160), anchor: const Offset(184, 158));
  }

  void _drawMonohybrid(Canvas canvas) {
    _drawLabel(canvas, 'Parents:   TT (Tall)   ×   tt (Dwarf)', const Offset(170, 22),
        align: TextAlign.center, size: 10.5, color: lineColor);
    _arrow(canvas, const Offset(170, 32), const Offset(170, 48), lineColor);
    _drawLabel(canvas, 'F₁ Generation: All Tt (Tall)', const Offset(170, 60),
        align: TextAlign.center, size: 10);
    _drawLabel(canvas, 'Selfing Tt × Tt  →  F₂ Punnett Square:', const Offset(170, 80),
        align: TextAlign.center, size: 9, color: subInk);

    // Punnett grid
    const gx = 110.0;
    const gy = 98.0;
    const cw = 64.0;
    const ch = 36.0;
    final cells = [
      ('TT\nTall', const Color(0xFF16A36A)),
      ('Tt\nTall', const Color(0xFF22C55E)),
      ('Tt\nTall', const Color(0xFF22C55E)),
      ('tt\nDwarf', const Color(0xFFD97706)),
    ];
    _drawLabel(canvas, 'T', const Offset(gx + 32, gy - 8), align: TextAlign.center);
    _drawLabel(canvas, 't', const Offset(gx + 96, gy - 8), align: TextAlign.center);
    _drawLabel(canvas, 'T', const Offset(gx - 12, gy + 18), align: TextAlign.center);
    _drawLabel(canvas, 't', const Offset(gx - 12, gy + 54), align: TextAlign.center);

    for (int r = 0; r < 2; r++) {
      for (int c = 0; c < 2; c++) {
        final (text, color) = cells[r * 2 + c];
        final rect = Rect.fromLTWH(gx + c * cw, gy + r * ch, cw, ch);
        canvas.drawRect(rect, Paint()..color = color.withValues(alpha: 0.2));
        canvas.drawRect(rect, Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 1.5);
        _drawLabel(canvas, text, rect.center, align: TextAlign.center, color: color, size: 9);
      }
    }
    _drawLabel(canvas, 'Phenotypic: 3 Tall : 1 Dwarf   |   Genotypic: 1 TT : 2 Tt : 1 tt',
        const Offset(170, 192), align: TextAlign.center, size: 9, color: lineColor);
  }

  void _drawSexDetermination(Canvas canvas) {
    _drawLabel(canvas, 'Father (XY)', const Offset(92, 28), align: TextAlign.center, color: const Color(0xFF2563EB), size: 11);
    _drawLabel(canvas, 'Mother (XX)', const Offset(248, 28), align: TextAlign.center, color: const Color(0xFFEC4899), size: 11);

    final gametes = [(62.0, 'X'), (122.0, 'Y'), (218.0, 'X'), (278.0, 'X')];
    for (final (x, g) in gametes) {
      final col = x < 170 ? const Color(0xFF2563EB) : const Color(0xFFEC4899);
      canvas.drawCircle(Offset(x, 76), 17, Paint()..color = col.withValues(alpha: 0.18));
      canvas.drawCircle(Offset(x, 76), 17, Paint()..color = col..style = PaintingStyle.stroke..strokeWidth = 2);
      _drawLabel(canvas, g, Offset(x, 76), align: TextAlign.center, color: col, size: 11);
    }
    _arrow(canvas, const Offset(86, 40), const Offset(68, 59), const Color(0xFF2563EB));
    _arrow(canvas, const Offset(98, 40), const Offset(116, 59), const Color(0xFF2563EB));
    _arrow(canvas, const Offset(242, 40), const Offset(224, 59), const Color(0xFFEC4899));
    _arrow(canvas, const Offset(254, 40), const Offset(272, 59), const Color(0xFFEC4899));

    // Outcomes
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(56, 128, 98, 38), const Radius.circular(12)),
        Paint()..color = const Color(0xFFEC4899).withValues(alpha: 0.18));
    _drawLabel(canvas, 'XX · Girl (50%)', const Offset(105, 147), align: TextAlign.center, color: const Color(0xFFBE185D));

    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(186, 128, 98, 38), const Radius.circular(12)),
        Paint()..color = const Color(0xFF2563EB).withValues(alpha: 0.18));
    _drawLabel(canvas, 'XY · Boy (50%)', const Offset(235, 147), align: TextAlign.center, color: const Color(0xFF1D4ED8));

    _arrow(canvas, const Offset(62, 94), const Offset(92, 126), const Color(0xFFEC4899), width: 1.5);
    _arrow(canvas, const Offset(218, 94), const Offset(120, 126), const Color(0xFFEC4899), width: 1.5);
    _arrow(canvas, const Offset(122, 94), const Offset(220, 126), const Color(0xFF2563EB), width: 1.5);
    _arrow(canvas, const Offset(278, 94), const Offset(250, 126), const Color(0xFF2563EB), width: 1.5);

    _drawLabel(canvas, 'Father’s sperm (X or Y) determines sex of the child',
        const Offset(170, 188), align: TextAlign.center, size: 9, color: lineColor);
  }

  void _drawFoodPyramid(Canvas canvas) {
    final levels = [
      (24.0, 74.0, 'T₄ · 10 J · Top Carnivore', const Color(0xFFDC2626)),
      (64.0, 134.0, 'T₃ · 100 J · Secondary', const Color(0xFFD97706)),
      (104.0, 198.0, 'T₂ · 1,000 J · Primary', const Color(0xFF0D9488)),
      (144.0, 266.0, 'T₁ · 10,000 J · Producers', const Color(0xFF16A36A)),
    ];
    for (final (y, w, text, color) in levels) {
      final rect = Rect.fromCenter(center: Offset(170, y + 16), width: w, height: 32);
      canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(8)), Paint()..color = color);
      _drawLabel(canvas, text, rect.center, align: TextAlign.center, color: Colors.white, size: 8.5);
    }
    _drawLabel(canvas, '90% energy lost\nas heat at each step', const Offset(300, 96), align: TextAlign.center, size: 8, color: const Color(0xFFDC2626));
    _drawLabel(canvas, 'Unidirectional flow · Only 10% moves up!', const Offset(170, 194), align: TextAlign.center, size: 9, color: lineColor);
  }

  @override
  bool shouldRepaint(covariant _BioDiagramPainter old) =>
      old.type != type || old.isDark != isDark;
}
