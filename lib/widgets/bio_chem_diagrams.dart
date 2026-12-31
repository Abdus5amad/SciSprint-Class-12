import 'package:material_ui/material_ui.dart';

/// Clean, textbook-accurate scientific vector diagrams rendered natively with
/// [CustomPainter] on white paper cards inside Biology & Chemistry handwritten
/// notes. Returns `null` when a chapter has no custom schematic mapped.
Widget? chapterSchematicDiagram(String chapterId) {
  final spec = _specs[chapterId];
  if (spec == null) return null;
  return _SchematicCard(spec: spec);
}

class _SchematicSpec {
  final String title;
  final String caption;
  final Color accent;
  final CustomPainter painter;

  const _SchematicSpec({
    required this.title,
    required this.caption,
    required this.accent,
    required this.painter,
  });
}

final Map<String, _SchematicSpec> _specs = {
  // === BIOLOGY ===
  'bio12_ch01': _SchematicSpec(
    title: 'Double Fertilisation (Angiosperms)',
    caption: 'Syngamy (2n zygote) + Triple fusion (3n PEN) occur inside every embryo sac.',
    accent: const Color(0xFF15803D),
    painter: _DoubleFertPainter(),
  ),
  'bio12_ch04_mendel': _SchematicSpec(
    title: 'Incomplete Dominance · F2 Punnett Square',
    caption: 'Antirrhinum (Snapdragon): Phenotypic & Genotypic ratio = 1 : 2 : 1.',
    accent: const Color(0xFF15803D),
    painter: _PunnettPainter(),
  ),
  'bio12_ch04': _SchematicSpec(
    title: 'DNA Replication Fork (Semi-Conservative)',
    caption: 'Leading strand grows continuously (5′→3′); lagging strand forms Okazaki fragments.',
    accent: const Color(0xFF15803D),
    painter: _ReplicationForkPainter(),
  ),
  'bio12_ch09': _SchematicSpec(
    title: 'PCR Thermal Cycle (3 Steps)',
    caption: 'Repeats 30–35 cycles using heat-stable Taq polymerase to amplify DNA exponentially.',
    accent: const Color(0xFF15803D),
    painter: _PcrCyclePainter(),
  ),
  'bio12_ch12': _SchematicSpec(
    title: 'Pyramid of Energy (Lindeman’s 10% Law)',
    caption: 'ALWAYS upright — ~90% of energy is lost as heat at every trophic transfer.',
    accent: const Color(0xFF15803D),
    painter: _EnergyPyramidPainter(),
  ),

  // === CHEMISTRY ===
  'chem12_ch01': _SchematicSpec(
    title: 'Raoult’s Law: Ideal vs Non-Ideal Deviations',
    caption: 'Dashed green = positive deviation (ΔH > 0); dashed orange = negative deviation (ΔH < 0).',
    accent: const Color(0xFF0369A1),
    painter: _RaoultPainter(),
  ),
  'chem12_ch02': _SchematicSpec(
    title: 'Daniell Galvanic Cell (Zn | Zn²⁺ || Cu²⁺ | Cu)',
    caption: 'LOAN: Left Oxidation Anode (−). Electrons flow Zn → Cu; E°cell = +1.10 V.',
    accent: const Color(0xFF0369A1),
    painter: _DaniellCellPainter(),
  ),
  'chem12_ch03': _SchematicSpec(
    title: 'Activation Energy Profile (Catalyst Effect)',
    caption: 'Catalyst lowers Ea via an alternate pathway without changing ΔH.',
    accent: const Color(0xFF0369A1),
    painter: _ActivationEnergyPainter(),
  ),
  'chem12_ch05': _SchematicSpec(
    title: 'Octahedral Crystal Field Splitting (Δ₀)',
    caption: 'eg orbitals (dx²−y², dz²) rise by +0.6 Δ₀; t₂g orbitals drop by −0.4 Δ₀.',
    accent: const Color(0xFF0369A1),
    painter: _CrystalFieldPainter(),
  ),
  'chem12_ch06': _SchematicSpec(
    title: 'SN2 Backside Attack & Walden Inversion',
    caption: 'Single concerted step via pentacoordinate transition state → inverted configuration.',
    accent: const Color(0xFF0369A1),
    painter: _Sn2Painter(),
  ),

  // === PHYSICS ===
  'phy12_ch01': _SchematicSpec(
    title: 'Electric Dipole & Field Lines',
    caption: 'Field lines run +q → −q and NEVER intersect. Dipole moment p points −q → +q.',
    accent: const Color(0xFF6D28D9),
    painter: _DipolePainter(),
  ),
  'phy12_ch02': _SchematicSpec(
    title: 'Parallel Plate Capacitor with Dielectric (K)',
    caption: 'Dielectric reduces net field (E = E₀ / K) and increases capacitance (C′ = K C).',
    accent: const Color(0xFF6D28D9),
    painter: _CapacitorPainter(),
  ),
  'phy12_ch03': _SchematicSpec(
    title: 'Balanced Wheatstone Bridge',
    caption: 'Null deflection in galvanometer G (Ig = 0) gives the balance condition: P / Q = R / S.',
    accent: const Color(0xFF6D28D9),
    painter: _WheatstonePainter(),
  ),
  'phy12_ch07': _SchematicSpec(
    title: 'Series LCR Resonance Curve (I vs ω)',
    caption: 'At resonance ω₀ = 1/√(LC), XL = XC, impedance Z = R (min), and current I is max.',
    accent: const Color(0xFF6D28D9),
    painter: _LcrResonancePainter(),
  ),
  'phy12_ch10': _SchematicSpec(
    title: 'Young’s Double Slit Experiment (YDSE)',
    caption: 'Fringe width β = λD / d. Immersing in liquid of index n reduces β to β / n.',
    accent: const Color(0xFF6D28D9),
    painter: _YdsePainter(),
  ),
  'phy12_ch11': _SchematicSpec(
    title: 'Photoelectric Stopping Potential (V₀ vs ν)',
    caption: 'Straight line with universal slope h / e, x-intercept ν₀ (threshold), y-intercept −Φ₀ / e.',
    accent: const Color(0xFF6D28D9),
    painter: _PhotoelectricPainter(),
  ),
  'phy12_ch12': _SchematicSpec(
    title: 'Hydrogen Atom Energy Levels & Spectral Series',
    caption: 'Lyman (UV, n=1), Balmer (Visible, n=2), Paschen (IR, n=3). En = −13.6 / n² eV.',
    accent: const Color(0xFF6D28D9),
    painter: _BohrPainter(),
  ),
  'phy12_ch14': _SchematicSpec(
    title: 'p-n Junction: Forward vs Reverse Bias',
    caption: 'Forward bias shrinks the depletion region (conducts); reverse bias widens it (blocks).',
    accent: const Color(0xFF6D28D9),
    painter: _PnJunctionPainter(),
  ),
};

class _SchematicCard extends StatelessWidget {
  final _SchematicSpec spec;
  const _SchematicCard({required this.spec});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFCBD5E1), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.schema_outlined, size: 15, color: spec.accent),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  spec.title,
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: spec.accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            height: 156,
            child: CustomPaint(painter: spec.painter),
          ),
          const SizedBox(height: 6),
          Text(
            spec.caption,
            style: const TextStyle(
              fontFamily: 'serif',
              fontStyle: FontStyle.italic,
              fontSize: 11.5,
              color: Color(0xFF475569),
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

void _drawText(
  Canvas canvas,
  String text,
  Offset offset, {
  Color color = const Color(0xFF1E293B),
  double size = 11,
  bool bold = false,
  TextAlign align = TextAlign.left,
  double? centerX,
}) {
  final tp = TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(
        color: color,
        fontSize: size,
        fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
        height: 1.2,
      ),
    ),
    textAlign: align,
    textDirection: TextDirection.ltr,
  )..layout();
  final pos = centerX != null
      ? Offset(centerX - tp.width / 2, offset.dy)
      : offset;
  tp.paint(canvas, pos);
}

void _drawArrow(Canvas canvas, Offset a, Offset b, Paint paint) {
  canvas.drawLine(a, b, paint);
  final dir = b - a;
  final len = dir.distance;
  if (len == 0) return;
  final ux = dir.dx / len;
  final uy = dir.dy / len;
  const s = 6.5;
  final p1 = Offset(b.dx - s * ux + s * 0.55 * uy, b.dy - s * uy - s * 0.55 * ux);
  final p2 = Offset(b.dx - s * ux - s * 0.55 * uy, b.dy - s * uy + s * 0.55 * ux);
  canvas.drawLine(b, p1, paint);
  canvas.drawLine(b, p2, paint);
}

class _DoubleFertPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final boxFill = Paint()..color = const Color(0xFFDCFCE7);
    final boxFill2 = Paint()..color = const Color(0xFFFEF08A);
    final border = Paint()
      ..color = const Color(0xFF15803D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final arrow = Paint()
      ..color = const Color(0xFFDC2626)
      ..strokeWidth = 1.8;

    // Row 1: Syngamy
    final r1 = RRect.fromRectAndRadius(Rect.fromLTWH(8, 22, w * 0.44, 42), const Radius.circular(8));
    final r1b = RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.58, 22, w * 0.38, 42), const Radius.circular(8));
    canvas.drawRRect(r1, boxFill);
    canvas.drawRRect(r1, border);
    canvas.drawRRect(r1b, boxFill2);
    canvas.drawRRect(r1b, border);
    _drawText(canvas, 'Male gamete (n) + Egg (n)', Offset(0, 36), size: 10.5, bold: true, centerX: r1.center.dx);
    _drawText(canvas, 'Zygote (2n)\n→ Embryo', Offset(0, 29), size: 10.5, bold: true, align: TextAlign.center, centerX: r1b.center.dx);
    _drawArrow(canvas, Offset(r1.right + 4, 43), Offset(r1b.left - 4, 43), arrow);
    _drawText(canvas, 'SYNGAMY', const Offset(0, 6), color: const Color(0xFF15803D), size: 10, bold: true, centerX: w * 0.5);

    // Row 2: Triple fusion
    final r2 = RRect.fromRectAndRadius(Rect.fromLTWH(8, 96, w * 0.44, 44), const Radius.circular(8));
    final r2b = RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.58, 96, w * 0.38, 44), const Radius.circular(8));
    canvas.drawRRect(r2, boxFill);
    canvas.drawRRect(r2, border);
    canvas.drawRRect(r2b, boxFill2);
    canvas.drawRRect(r2b, border);
    _drawText(canvas, 'Male (n) + 2 Polar (n+n)', Offset(0, 111), size: 10.5, bold: true, centerX: r2.center.dx);
    _drawText(canvas, 'PEN (3n)\n→ Endosperm', Offset(0, 104), size: 10.5, bold: true, align: TextAlign.center, centerX: r2b.center.dx);
    _drawArrow(canvas, Offset(r2.right + 4, 118), Offset(r2b.left - 4, 118), arrow);
    _drawText(canvas, 'TRIPLE FUSION', const Offset(0, 80), color: const Color(0xFFBE185D), size: 10, bold: true, centerX: w * 0.5);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PunnettPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    const cell = 50.0;
    final left = cx - cell;
    const top = 30.0;

    final pBorder = Paint()
      ..color = const Color(0xFF334155)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;

    _drawText(canvas, 'R', Offset(left + 21, 10), bold: true, size: 12);
    _drawText(canvas, 'r', Offset(left + cell + 22, 10), bold: true, size: 12);
    _drawText(canvas, 'R', Offset(left - 18, top + 18), bold: true, size: 12);
    _drawText(canvas, 'r', Offset(left - 16, top + cell + 18), bold: true, size: 12);

    final cells = [
      (0, 0, 'RR\nRed', const Color(0xFFFECACA)),
      (1, 0, 'Rr\nPink', const Color(0xFFFBCFE8)),
      (0, 1, 'Rr\nPink', const Color(0xFFFBCFE8)),
      (1, 1, 'rr\nWhite', const Color(0xFFF1F5F9)),
    ];
    for (final (col, row, label, bg) in cells) {
      final rect = Rect.fromLTWH(left + col * cell, top + row * cell, cell, cell);
      canvas.drawRect(rect, Paint()..color = bg);
      canvas.drawRect(rect, pBorder);
      _drawText(canvas, label, Offset(0, rect.top + 12), size: 10.5, bold: true, align: TextAlign.center, centerX: rect.center.dx);
    }
    _drawText(canvas, 'Ratio: 1 Red : 2 Pink : 1 White', Offset(0, 136), color: const Color(0xFF15803D), size: 11, bold: true, centerX: cx);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ReplicationForkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final parent = Paint()
      ..color = const Color(0xFF1E3A8A)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;
    final newStrand = Paint()
      ..color = const Color(0xFFDC2626)
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    // Y-shaped template DNA
    canvas.drawLine(Offset(20, 78), Offset(w * 0.36, 78), parent);
    canvas.drawLine(Offset(w * 0.36, 78), Offset(w - 24, 30), parent);
    canvas.drawLine(Offset(w * 0.36, 78), Offset(w - 24, 126), parent);

    // Helicase oval
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.36, 78), width: 22, height: 16),
      Paint()..color = const Color(0xFFFEF08A),
    );
    _drawText(canvas, 'Helicase', Offset(w * 0.27, 94), size: 9.5, color: const Color(0xFF854D0E), bold: true);

    // Leading strand (continuous 5'->3')
    _drawArrow(canvas, Offset(w - 30, 44), Offset(w * 0.45, 74), newStrand);
    _drawText(canvas, 'Leading (5′→3′)', Offset(w * 0.56, 16), size: 10, color: const Color(0xFFDC2626), bold: true);

    // Lagging strand (Okazaki fragments)
    _drawArrow(canvas, Offset(w * 0.48, 86), Offset(w * 0.62, 99), newStrand);
    _drawArrow(canvas, Offset(w * 0.67, 102), Offset(w * 0.82, 114), newStrand);
    _drawText(canvas, 'Lagging (Okazaki)', Offset(w * 0.52, 128), size: 10, color: const Color(0xFFDC2626), bold: true);
    _drawText(canvas, '3′', const Offset(10, 70), size: 10, bold: true);
    _drawText(canvas, '5′', Offset(w - 16, 22), size: 10, bold: true);
    _drawText(canvas, '3′', Offset(w - 16, 120), size: 10, bold: true);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PcrCyclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final boxW = (w - 56) / 3;
    final steps = [
      ('1. Denaturation', '94 °C', 'Separate DNA\nstrands', const Color(0xFFFECACA), const Color(0xFFB91C1C)),
      ('2. Annealing', '55 °C', 'Primers bind\n3′ ends', const Color(0xFFBAE6FD), const Color(0xFF0369A1)),
      ('3. Extension', '72 °C', 'Taq pol adds\nnew nucleotides', const Color(0xFFBBF7D0), const Color(0xFF15803D)),
    ];
    final arrow = Paint()
      ..color = const Color(0xFF334155)
      ..strokeWidth = 1.6;
    for (var i = 0; i < 3; i++) {
      final (title, temp, desc, bg, fg) = steps[i];
      final x = 8 + i * (boxW + 20);
      final rr = RRect.fromRectAndRadius(Rect.fromLTWH(x, 30, boxW, 88), const Radius.circular(10));
      canvas.drawRRect(rr, Paint()..color = bg);
      canvas.drawRRect(rr, Paint()..color = fg..style = PaintingStyle.stroke..strokeWidth = 1.3);
      _drawText(canvas, title, Offset(0, 42), size: 10, bold: true, color: fg, centerX: rr.center.dx);
      _drawText(canvas, temp, Offset(0, 62), size: 14, bold: true, color: fg, centerX: rr.center.dx);
      _drawText(canvas, desc, Offset(0, 86), size: 9.5, align: TextAlign.center, centerX: rr.center.dx);
      if (i < 2) {
        _drawArrow(canvas, Offset(rr.right + 2, 74), Offset(rr.right + 18, 74), arrow);
      }
    }
    _drawText(canvas, '↻ Repeat ~30 cycles → ~1 billion copies', Offset(0, 132), size: 10.5, bold: true, color: const Color(0xFF15803D), centerX: w / 2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EnergyPyramidPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final tiers = [
      ('Tertiary (1 J)', 0.24, const Color(0xFFFBCFE8)),
      ('Secondary (10 J)', 0.42, const Color(0xFFFED7AA)),
      ('Primary (100 J)', 0.62, const Color(0xFFFEF08A)),
      ('Producers (1000 J)', 0.84, const Color(0xFFBBF7D0)),
    ];
    const h = 31.0;
    const gap = 4.0;
    final border = Paint()
      ..color = const Color(0xFF14532D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    for (var i = 0; i < tiers.length; i++) {
      final (label, frac, bg) = tiers[i];
      final tw = size.width * frac;
      final y = 10 + i * (h + gap);
      final rr = RRect.fromRectAndRadius(Rect.fromLTWH(cx - tw / 2, y, tw, h), const Radius.circular(6));
      canvas.drawRRect(rr, Paint()..color = bg);
      canvas.drawRRect(rr, border);
      _drawText(canvas, label, Offset(0, y + 9), size: 10.5, bold: true, centerX: cx);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RaoultPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const left = 36.0;
    final right = size.width - 24;
    const top = 16.0;
    const bottom = 128.0;
    final axis = Paint()..color = const Color(0xFF334155)..strokeWidth = 1.5;

    // Axes
    canvas.drawLine(Offset(left, top), Offset(left, bottom), axis);
    canvas.drawLine(Offset(left, bottom), Offset(right, bottom), axis);
    canvas.drawLine(Offset(right, top), Offset(right, bottom), axis);

    // Ideal straight line
    final ideal = Paint()..color = const Color(0xFF0369A1)..strokeWidth = 2.0;
    canvas.drawLine(Offset(left, 82), Offset(right, 38), ideal);

    // Positive deviation curve (above)
    final pos = Path()
      ..moveTo(left, 82)
      ..quadraticBezierTo((left + right) / 2, 22, right, 38);
    canvas.drawPath(pos, Paint()..color = const Color(0xFF15803D)..style = PaintingStyle.stroke..strokeWidth = 1.8);

    // Negative deviation curve (below)
    final neg = Path()
      ..moveTo(left, 82)
      ..quadraticBezierTo((left + right) / 2, 102, right, 38);
    canvas.drawPath(neg, Paint()..color = const Color(0xFFEA580C)..style = PaintingStyle.stroke..strokeWidth = 1.8);

    _drawText(canvas, 'VP', const Offset(10, 20), size: 10, bold: true);
    _drawText(canvas, 'xB = 0', const Offset(left - 10, 134), size: 9.5, bold: true);
    _drawText(canvas, 'xB = 1', Offset(right - 22, 134), size: 9.5, bold: true);
    _drawText(canvas, '+ve dev', Offset((left + right) / 2 - 22, 26), color: const Color(0xFF15803D), size: 9.5, bold: true);
    _drawText(canvas, 'Ideal', Offset((left + right) / 2 - 14, 52), color: const Color(0xFF0369A1), size: 9.5, bold: true);
    _drawText(canvas, '−ve dev', Offset((left + right) / 2 - 22, 86), color: const Color(0xFFEA580C), size: 9.5, bold: true);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DaniellCellPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final b1 = Rect.fromLTWH(20, 62, w * 0.30, 70);
    final b2 = Rect.fromLTWH(w - 20 - w * 0.30, 62, w * 0.30, 70);
    final tank = Paint()..color = const Color(0xFF0284C7)..style = PaintingStyle.stroke..strokeWidth = 1.6;
    canvas.drawRect(b1, Paint()..color = const Color(0xFFE0F2FE));
    canvas.drawRect(b2, Paint()..color = const Color(0xFFDBEAFE));
    canvas.drawRect(b1, tank);
    canvas.drawRect(b2, tank);

    // Electrodes
    canvas.drawRect(Rect.fromLTWH(b1.left + 16, 40, 12, 68), Paint()..color = const Color(0xFF64748B));
    canvas.drawRect(Rect.fromLTWH(b2.right - 28, 40, 12, 68), Paint()..color = const Color(0xFFB45309));

    // Wire + e- flow
    final wire = Paint()..color = const Color(0xFF1E293B)..strokeWidth = 1.8;
    canvas.drawLine(Offset(b1.left + 22, 40), Offset(b1.left + 22, 20), wire);
    canvas.drawLine(Offset(b2.right - 22, 40), Offset(b2.right - 22, 20), wire);
    _drawArrow(canvas, Offset(b1.left + 22, 20), Offset(b2.right - 22, 20), Paint()..color = const Color(0xFFDC2626)..strokeWidth = 2);
    _drawText(canvas, 'e⁻ flow (1.10 V)', Offset(0, 4), color: const Color(0xFFDC2626), size: 10, bold: true, centerX: w / 2);

    // Salt bridge
    final sb = Paint()..color = const Color(0xFF15803D)..style = PaintingStyle.stroke..strokeWidth = 6;
    final bridge = Path()
      ..moveTo(b1.right - 14, 92)
      ..lineTo(b1.right - 14, 52)
      ..lineTo(b2.left + 14, 52)
      ..lineTo(b2.left + 14, 92);
    canvas.drawPath(bridge, sb);
    _drawText(canvas, 'Salt Bridge', Offset(0, 36), color: const Color(0xFF15803D), size: 9, bold: true, centerX: w / 2);

    _drawText(canvas, 'Zn (−)\nAnode', Offset(0, 100), size: 9.5, bold: true, align: TextAlign.center, centerX: b1.center.dx + 4);
    _drawText(canvas, 'Cu (+)\nCathode', Offset(0, 100), size: 9.5, bold: true, align: TextAlign.center, centerX: b2.center.dx - 4);
    _drawText(canvas, 'ZnSO₄ (aq)', Offset(0, 136), size: 9.5, centerX: b1.center.dx);
    _drawText(canvas, 'CuSO₄ (aq)', Offset(0, 136), size: 9.5, centerX: b2.center.dx);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ActivationEnergyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const left = 36.0;
    final right = size.width - 20;
    const bottom = 132.0;
    final axis = Paint()..color = const Color(0xFF334155)..strokeWidth = 1.5;
    canvas.drawLine(const Offset(left, 14), const Offset(left, bottom), axis);
    canvas.drawLine(const Offset(left, bottom), Offset(right, bottom), axis);

    // Uncatalysed path
    final p1 = Path()
      ..moveTo(left + 14, 88)
      ..cubicTo(left + 70, 88, left + 85, 16, left + 140, 16)
      ..cubicTo(left + 195, 16, right - 60, 114, right - 14, 114);
    canvas.drawPath(p1, Paint()..color = const Color(0xFFDC2626)..style = PaintingStyle.stroke..strokeWidth = 2.0);

    // Catalysed path
    final p2 = Path()
      ..moveTo(left + 14, 88)
      ..cubicTo(left + 70, 88, left + 85, 50, left + 140, 50)
      ..cubicTo(left + 195, 50, right - 60, 114, right - 14, 114);
    canvas.drawPath(p2, Paint()..color = const Color(0xFF15803D)..style = PaintingStyle.stroke..strokeWidth = 2.0);

    _drawText(canvas, 'Reactants', const Offset(left + 8, 94), size: 9.5, bold: true);
    _drawText(canvas, 'Products', Offset(right - 58, 118), size: 9.5, bold: true);
    _drawText(canvas, 'Without catalyst (Ea)', const Offset(left + 90, 2), color: const Color(0xFFDC2626), size: 9.5, bold: true);
    _drawText(canvas, 'With catalyst (Ea′)', const Offset(left + 96, 56), color: const Color(0xFF15803D), size: 9.5, bold: true);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CrystalFieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final bar = Paint()..color = const Color(0xFF0369A1)..strokeWidth = 2.8;
    // Free ion 5 d-orbitals
    for (var i = 0; i < 5; i++) {
      final x = 14 + i * 16.0;
      canvas.drawLine(Offset(x, 78), Offset(x + 11, 78), bar);
    }
    _drawText(canvas, 'Free ion\n5 d-orbitals', const Offset(14, 90), size: 9.5, bold: true);

    // Split eg (2) & t2g (3)
    final rx = w - 110;
    canvas.drawLine(Offset(rx, 36), Offset(rx + 28, 36), Paint()..color = const Color(0xFFBE185D)..strokeWidth = 3);
    canvas.drawLine(Offset(rx + 42, 36), Offset(rx + 70, 36), Paint()..color = const Color(0xFFBE185D)..strokeWidth = 3);
    _drawText(canvas, 'eg  (+0.6 Δ₀)', Offset(rx - 4, 18), color: const Color(0xFFBE185D), size: 9.5, bold: true);

    for (var i = 0; i < 3; i++) {
      final x = rx - 12 + i * 32.0;
      canvas.drawLine(Offset(x, 110), Offset(x + 24, 110), Paint()..color = const Color(0xFF15803D)..strokeWidth = 3);
    }
    _drawText(canvas, 't₂g  (−0.4 Δ₀)', Offset(rx - 6, 120), color: const Color(0xFF15803D), size: 9.5, bold: true);

    // Delta_o arrow
    _drawArrow(canvas, Offset(w * 0.56, 108), Offset(w * 0.56, 38), Paint()..color = const Color(0xFF475569)..strokeWidth = 1.5);
    _drawText(canvas, 'Δ₀', Offset(w * 0.56 - 18, 66), bold: true, size: 12);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Sn2Painter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final arrow = Paint()..color = const Color(0xFFDC2626)..strokeWidth = 2;
    _drawText(canvas, 'Nu⁻', const Offset(14, 62), color: const Color(0xFF0369A1), size: 13, bold: true);
    _drawArrow(canvas, const Offset(44, 70), const Offset(82, 70), arrow);

    _drawText(canvas, 'R₃C—X', const Offset(88, 62), size: 13, bold: true);
    _drawArrow(canvas, Offset(142, 70), Offset(w * 0.56, 70), arrow);

    // Transition state bracket
    _drawText(canvas, '[Nu···CR₃···X]⁻', Offset(0, 58), color: const Color(0xFF7C3AED), size: 11.5, bold: true, centerX: w * 0.72);
    _drawText(canvas, 'Backside attack\n(1 step · Rate = k[RX][Nu⁻])', Offset(0, 98), color: const Color(0xFF15803D), size: 10, bold: true, align: TextAlign.center, centerX: w * 0.5);
    _drawText(canvas, 'Result: Walden Inversion', Offset(0, 128), color: const Color(0xFFBE185D), size: 10.5, bold: true, centerX: w * 0.5);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DipolePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = 72.0;
    final lx = cx - 64;
    final rx = cx + 64;

    // Field arcs from +q (right) to -q (left)
    final field = Paint()
      ..color = const Color(0xFF475569)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    for (final h in [26.0, 52.0]) {
      final topArc = Path()
        ..moveTo(rx, cy - 10)
        ..quadraticBezierTo(cx, cy - h - 14, lx, cy - 10);
      final botArc = Path()
        ..moveTo(rx, cy + 10)
        ..quadraticBezierTo(cx, cy + h + 14, lx, cy + 10);
      canvas.drawPath(topArc, field);
      canvas.drawPath(botArc, field);
      _drawArrow(canvas, Offset(cx + 6, cy - h * 0.55 - 8), Offset(cx - 6, cy - h * 0.55 - 8), field);
      _drawArrow(canvas, Offset(cx + 6, cy + h * 0.55 + 8), Offset(cx - 6, cy + h * 0.55 + 8), field);
    }

    // Dipole moment arrow (-q -> +q)
    _drawArrow(canvas, Offset(lx + 18, cy), Offset(rx - 18, cy), Paint()..color = const Color(0xFF6D28D9)..strokeWidth = 2.4);
    _drawText(canvas, 'p = q · 2a', Offset(0, cy - 18), color: const Color(0xFF6D28D9), size: 10.5, bold: true, centerX: cx);

    // Charges
    canvas.drawCircle(Offset(lx, cy), 14, Paint()..color = const Color(0xFFBAE6FD));
    canvas.drawCircle(Offset(lx, cy), 14, Paint()..color = const Color(0xFF0369A1)..style = PaintingStyle.stroke..strokeWidth = 1.5);
    _drawText(canvas, '−q', Offset(0, cy - 7), color: const Color(0xFF0C4A6E), size: 11, bold: true, centerX: lx);

    canvas.drawCircle(Offset(rx, cy), 14, Paint()..color = const Color(0xFFFECACA));
    canvas.drawCircle(Offset(rx, cy), 14, Paint()..color = const Color(0xFFB91C1C)..style = PaintingStyle.stroke..strokeWidth = 1.5);
    _drawText(canvas, '+q', Offset(0, cy - 7), color: const Color(0xFF7F1D1D), size: 11, bold: true, centerX: rx);

    _drawText(canvas, '2a', Offset(0, cy + 4), color: const Color(0xFF334155), size: 10, bold: true, centerX: cx);
    _drawText(canvas, 'E_axial : E_eq = 2 : 1  (short dipole)', Offset(0, 134), color: const Color(0xFF15803D), size: 10.5, bold: true, centerX: cx);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CapacitorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final p1 = Rect.fromLTWH(cx - 56, 22, 10, 96);
    final p2 = Rect.fromLTWH(cx + 46, 22, 10, 96);
    final dielectric = Rect.fromLTWH(cx - 34, 26, 68, 88);

    canvas.drawRect(dielectric, Paint()..color = const Color(0xFFEDE9FE));
    canvas.drawRect(dielectric, Paint()..color = const Color(0xFF7C3AED)..style = PaintingStyle.stroke..strokeWidth = 1.3);
    canvas.drawRect(p1, Paint()..color = const Color(0xFFDC2626));
    canvas.drawRect(p2, Paint()..color = const Color(0xFF0369A1));

    _drawText(canvas, '+Q', Offset(cx - 82, 62), color: const Color(0xFFB91C1C), size: 11, bold: true);
    _drawText(canvas, '−Q', Offset(cx + 62, 62), color: const Color(0xFF0369A1), size: 11, bold: true);
    _drawText(canvas, 'Dielectric\nK\nE = E₀ / K', Offset(0, 48), color: const Color(0xFF4C1D95), size: 10, bold: true, align: TextAlign.center, centerX: cx);
    _drawArrow(canvas, Offset(cx - 44, 130), Offset(cx + 44, 130), Paint()..color = const Color(0xFF334155)..strokeWidth = 1.5);
    _drawText(canvas, 'd', Offset(0, 134), size: 10.5, bold: true, centerX: cx);
    _drawText(canvas, 'C′ = K ε₀ A / d', Offset(0, 4), color: const Color(0xFF6D28D9), size: 10.5, bold: true, centerX: cx);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WheatstonePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    const top = 16.0;
    const mid = 72.0;
    const bot = 128.0;
    final left = cx - 80;
    final right = cx + 80;
    final wire = Paint()..color = const Color(0xFF334155)..strokeWidth = 1.8;

    final a = Offset(left, mid);
    final b = Offset(cx, top);
    final c = Offset(right, mid);
    final d = Offset(cx, bot);
    canvas.drawLine(a, b, wire);
    canvas.drawLine(b, c, wire);
    canvas.drawLine(a, d, wire);
    canvas.drawLine(d, c, wire);
    canvas.drawLine(b, d, Paint()..color = const Color(0xFF6D28D9)..strokeWidth = 1.5);

    canvas.drawCircle(Offset(cx, mid), 14, Paint()..color = const Color(0xFFEDE9FE));
    canvas.drawCircle(Offset(cx, mid), 14, Paint()..color = const Color(0xFF6D28D9)..style = PaintingStyle.stroke..strokeWidth = 1.5);
    _drawText(canvas, 'G', Offset(0, mid - 7), color: const Color(0xFF4C1D95), size: 12, bold: true, centerX: cx);

    _drawText(canvas, 'P', Offset(cx - 52, 26), bold: true, size: 12, color: const Color(0xFF0369A1));
    _drawText(canvas, 'Q', Offset(cx + 42, 26), bold: true, size: 12, color: const Color(0xFF0369A1));
    _drawText(canvas, 'R', Offset(cx - 52, 102), bold: true, size: 12, color: const Color(0xFF15803D));
    _drawText(canvas, 'S', Offset(cx + 42, 102), bold: true, size: 12, color: const Color(0xFF15803D));
    _drawText(canvas, 'Balanced (Ig = 0):  P / Q = R / S', Offset(0, 138), color: const Color(0xFFBE185D), size: 10.5, bold: true, centerX: cx);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LcrResonancePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const left = 36.0;
    final right = size.width - 24;
    const bottom = 128.0;
    final peakX = (left + right) / 2;
    final axis = Paint()..color = const Color(0xFF334155)..strokeWidth = 1.5;
    canvas.drawLine(const Offset(left, 16), const Offset(left, bottom), axis);
    canvas.drawLine(const Offset(left, bottom), Offset(right, bottom), axis);

    // Sharp resonance curve (low R)
    final c1 = Path()
      ..moveTo(left + 6, bottom - 6)
      ..cubicTo(peakX - 42, bottom - 8, peakX - 24, 24, peakX, 24)
      ..cubicTo(peakX + 24, 24, peakX + 42, bottom - 8, right - 6, bottom - 6);
    canvas.drawPath(c1, Paint()..color = const Color(0xFF6D28D9)..style = PaintingStyle.stroke..strokeWidth = 2.2);

    // Broad curve (high R)
    final c2 = Path()
      ..moveTo(left + 6, bottom - 4)
      ..cubicTo(peakX - 50, bottom - 18, peakX - 30, 74, peakX, 74)
      ..cubicTo(peakX + 30, 74, peakX + 50, bottom - 18, right - 6, bottom - 4);
    canvas.drawPath(c2, Paint()..color = const Color(0xFF0369A1)..style = PaintingStyle.stroke..strokeWidth = 1.6);

    // Peak dashed line
    canvas.drawLine(Offset(peakX, 24), Offset(peakX, bottom), Paint()..color = const Color(0xFFDC2626)..strokeWidth = 1.2);
    _drawText(canvas, 'I_max', Offset(peakX + 6, 22), color: const Color(0xFF6D28D9), size: 9.5, bold: true);
    _drawText(canvas, 'Low R (sharp)', Offset(peakX + 28, 44), color: const Color(0xFF6D28D9), size: 9, bold: true);
    _drawText(canvas, 'High R', Offset(peakX + 34, 84), color: const Color(0xFF0369A1), size: 9, bold: true);
    _drawText(canvas, 'I', const Offset(16, 18), bold: true, size: 11);
    _drawText(canvas, 'ω₀ = 1/√(LC)', Offset(0, 134), color: const Color(0xFFDC2626), size: 10, bold: true, centerX: peakX);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _YdsePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    const slitX = 48.0;
    final screenX = w - 42;
    const s1y = 48.0;
    const s2y = 96.0;
    const py = 36.0;

    // Barrier with two slits
    final wall = Paint()..color = const Color(0xFF334155)..strokeWidth = 4;
    canvas.drawLine(const Offset(slitX, 16), const Offset(slitX, s1y - 6), wall);
    canvas.drawLine(const Offset(slitX, s1y + 6), const Offset(slitX, s2y - 6), wall);
    canvas.drawLine(const Offset(slitX, s2y + 6), const Offset(slitX, 128), wall);

    // Screen
    canvas.drawLine(Offset(screenX, 16), Offset(screenX, 128), Paint()..color = const Color(0xFF0369A1)..strokeWidth = 3);

    // Rays
    final ray = Paint()..color = const Color(0xFFDC2626)..strokeWidth = 1.4;
    canvas.drawLine(const Offset(slitX, s1y), Offset(screenX, py), ray);
    canvas.drawLine(const Offset(slitX, s2y), Offset(screenX, py), ray);

    _drawText(canvas, 'S₁', const Offset(22, s1y - 7), bold: true, size: 11);
    _drawText(canvas, 'S₂', const Offset(22, s2y - 7), bold: true, size: 11);
    _drawText(canvas, 'd', const Offset(30, 66), color: const Color(0xFF6D28D9), bold: true, size: 11);
    _drawText(canvas, 'P (Bright)', Offset(screenX - 58, py - 18), color: const Color(0xFF15803D), size: 9.5, bold: true);
    _drawText(canvas, 'D (screen distance)', Offset(0, 134), color: const Color(0xFF0369A1), size: 10, bold: true, centerX: (slitX + screenX) / 2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PhotoelectricPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const left = 48.0;
    final right = size.width - 24;
    const zeroY = 86.0;
    final axis = Paint()..color = const Color(0xFF334155)..strokeWidth = 1.5;
    canvas.drawLine(const Offset(left, 14), const Offset(left, 136), axis);
    canvas.drawLine(const Offset(left - 8, zeroY), Offset(right, zeroY), axis);

    // Stopping potential straight line
    final line = Paint()..color = const Color(0xFF6D28D9)..strokeWidth = 2.4;
    canvas.drawLine(const Offset(left, 122), Offset(right - 20, 22), line);

    _drawText(canvas, 'V₀', const Offset(24, 14), bold: true, size: 11);
    _drawText(canvas, 'ν (freq)', Offset(right - 46, zeroY + 6), bold: true, size: 10);
    _drawText(canvas, 'ν₀', const Offset(left + 58, zeroY + 6), color: const Color(0xFFDC2626), bold: true, size: 10.5);
    _drawText(canvas, '−Φ₀/e', const Offset(6, 116), color: const Color(0xFFBE185D), bold: true, size: 9.5);
    _drawText(canvas, 'Slope = h / e', Offset(left + 96, 30), color: const Color(0xFF6D28D9), bold: true, size: 10.5);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BohrPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const left = 44.0;
    final right = size.width - 20;
    final levels = [
      (22.0, 'n=4  −0.85 eV'),
      (46.0, 'n=3  −1.51 eV'),
      (78.0, 'n=2  −3.40 eV'),
      (124.0, 'n=1  −13.6 eV'),
    ];
    for (final (y, label) in levels) {
      canvas.drawLine(Offset(left, y), Offset(right, y), Paint()..color = const Color(0xFF334155)..strokeWidth = 1.6);
      _drawText(canvas, label, Offset(left, y - 14), size: 9.2, bold: true);
    }

    // Arrows: Lyman, Balmer, Paschen
    _drawArrow(canvas, Offset(right - 108, 46), Offset(right - 108, 122), Paint()..color = const Color(0xFF7C3AED)..strokeWidth = 2);
    _drawText(canvas, 'Lyman\n(UV)', Offset(right - 126, 128), color: const Color(0xFF7C3AED), size: 9, bold: true);

    _drawArrow(canvas, Offset(right - 64, 22), Offset(right - 64, 76), Paint()..color = const Color(0xFF15803D)..strokeWidth = 2);
    _drawText(canvas, 'Balmer\n(Visible)', Offset(right - 84, 82), color: const Color(0xFF15803D), size: 9, bold: true);

    _drawArrow(canvas, Offset(right - 22, 22), Offset(right - 22, 44), Paint()..color = const Color(0xFFDC2626)..strokeWidth = 2);
    _drawText(canvas, 'Paschen\n(IR)', Offset(right - 40, 48), color: const Color(0xFFDC2626), size: 9, bold: true);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PnJunctionPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    // Top: Forward bias (narrow depletion)
    final fLeft = Rect.fromLTWH(28, 22, cx - 40, 42);
    final fDep = Rect.fromLTWH(cx - 12, 22, 24, 42);
    final fRight = Rect.fromLTWH(cx + 12, 22, cx - 40, 42);
    canvas.drawRect(fLeft, Paint()..color = const Color(0xFFBBF7D0));
    canvas.drawRect(fDep, Paint()..color = const Color(0xFFFEF08A));
    canvas.drawRect(fRight, Paint()..color = const Color(0xFFBAE6FD));
    _drawText(canvas, 'p (+)', Offset(0, 36), size: 10, bold: true, centerX: fLeft.center.dx);
    _drawText(canvas, 'n (−)', Offset(0, 36), size: 10, bold: true, centerX: fRight.center.dx);
    _drawText(canvas, 'Forward Bias → narrow depletion (CONDUCTS)', Offset(0, 6), color: const Color(0xFF15803D), size: 9.8, bold: true, centerX: cx);

    // Bottom: Reverse bias (wide depletion)
    final rLeft = Rect.fromLTWH(28, 92, cx - 64, 42);
    final rDep = Rect.fromLTWH(cx - 36, 92, 72, 42);
    final rRight = Rect.fromLTWH(cx + 36, 92, cx - 64, 42);
    canvas.drawRect(rLeft, Paint()..color = const Color(0xFFFECACA));
    canvas.drawRect(rDep, Paint()..color = const Color(0xFFFED7AA));
    canvas.drawRect(rRight, Paint()..color = const Color(0xFFDDD6FE));
    _drawText(canvas, 'p (−)', Offset(0, 106), size: 10, bold: true, centerX: rLeft.center.dx);
    _drawText(canvas, 'n (+)', Offset(0, 106), size: 10, bold: true, centerX: rRight.center.dx);
    _drawText(canvas, 'Reverse Bias → wide depletion (BLOCKS)', Offset(0, 76), color: const Color(0xFFB91C1C), size: 9.8, bold: true, centerX: cx);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

