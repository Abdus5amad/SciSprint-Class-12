import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

/// Helper to draw crisp text labels on a simulation canvas.
void drawSimLabel(
  Canvas canvas,
  String text,
  Offset pos, {
  Color color = Colors.white,
  double fontSize = 10.5,
  FontWeight weight = FontWeight.w700,
  TextAlign align = TextAlign.center,
  bool centered = true,
  Color? bg,
}) {
  final tp = TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: weight,
        fontFamily: 'Roboto',
      ),
    ),
    textAlign: align,
    textDirection: TextDirection.ltr,
  )..layout();
  final origin = centered
      ? Offset(pos.dx - tp.width / 2, pos.dy - tp.height / 2)
      : pos;
  if (bg != null) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(origin.dx - 4, origin.dy - 2, tp.width + 8, tp.height + 4),
        const Radius.circular(5),
      ),
      Paint()..color = bg,
    );
  }
  tp.paint(canvas, origin);
}

void drawSimArrow(
  Canvas canvas,
  Offset from,
  Offset to,
  Paint paint, {
  double head = 7,
}) {
  canvas.drawLine(from, to, paint);
  final ang = math.atan2(to.dy - from.dy, to.dx - from.dx);
  final p = Path()
    ..moveTo(to.dx, to.dy)
    ..lineTo(
      to.dx - head * math.cos(ang - 0.45),
      to.dy - head * math.sin(ang - 0.45),
    )
    ..lineTo(
      to.dx - head * math.cos(ang + 0.45),
      to.dy - head * math.sin(ang + 0.45),
    )
    ..close();
  canvas.drawPath(p, Paint()..color = paint.color);
}

/// ─────────────────────────── BIOLOGY PAINTERS (7) ───────────────────────────

class DoubleFertPainter extends CustomPainter {
  final double t;
  final bool showLabels;
  final Color accent;
  DoubleFertPainter({required this.t, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final h = size.height;

    // Pistil outline (stigma + style + ovary)
    final pistilPaint = Paint()
      ..color = const Color(0xFF1F3A2E)
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = accent
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Stigma
    final stigma = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx, h * 0.14), width: 68, height: 22),
      const Radius.circular(11),
    );
    canvas.drawRRect(stigma, pistilPaint);
    canvas.drawRRect(stigma, stroke);

    // Style tube
    final styleRect = Rect.fromCenter(center: Offset(cx, h * 0.34), width: 28, height: h * 0.34);
    canvas.drawRect(styleRect, pistilPaint);
    canvas.drawLine(Offset(cx - 14, h * 0.19), Offset(cx - 14, h * 0.52), stroke);
    canvas.drawLine(Offset(cx + 14, h * 0.19), Offset(cx + 14, h * 0.52), stroke);

    // Ovary & Embryo sac
    final ovaryRect = Rect.fromCenter(center: Offset(cx, h * 0.70), width: 138, height: h * 0.42);
    canvas.drawOval(ovaryRect, pistilPaint);
    canvas.drawOval(ovaryRect, stroke);

    final sacRect = Rect.fromCenter(center: Offset(cx, h * 0.70), width: 88, height: h * 0.30);
    canvas.drawOval(sacRect, Paint()..color = const Color(0xFF0E1D17));
    canvas.drawOval(sacRect, Paint()..color = const Color(0xFF4ADE80)..strokeWidth = 1.4..style = PaintingStyle.stroke);

    // Antipodals (bottom)
    for (final dx in [-14.0, 0.0, 14.0]) {
      canvas.drawCircle(Offset(cx + dx, h * 0.80), 5, Paint()..color = const Color(0xFF60A5FA));
    }

    // Polar nuclei (center) -> turn bright when fused
    final fused = t > 0.78;
    canvas.drawCircle(
      Offset(cx - (fused ? 2 : 7), h * 0.70),
      fused ? 10 : 7,
      Paint()..color = fused ? const Color(0xFFF59E0B) : const Color(0xFFFBBF24),
    );
    if (!fused) {
      canvas.drawCircle(Offset(cx + 7, h * 0.70), 7, Paint()..color = const Color(0xFFFBBF24));
    }

    // Egg cell + synergids (top of embryo sac / micropyle end)
    final zygote = t > 0.65;
    canvas.drawCircle(
      Offset(cx, h * 0.60),
      zygote ? 10 : 7.5,
      Paint()..color = zygote ? const Color(0xFF22C55E) : const Color(0xFFF472B6),
    );
    canvas.drawCircle(Offset(cx - 14, h * 0.59), 4.5, Paint()..color = const Color(0xFF94A3B8));
    canvas.drawCircle(Offset(cx + 14, h * 0.59), 4.5, Paint()..color = const Color(0xFF94A3B8));

    // Pollen grain & animated pollen tube
    canvas.drawCircle(Offset(cx, h * 0.11), 8, Paint()..color = const Color(0xFFF59E0B));
    final tubeProgress = (t * 1.45).clamp(0.0, 1.0);
    final tubeEndY = h * (0.14 + 0.43 * tubeProgress);
    canvas.drawLine(
      Offset(cx, h * 0.14),
      Offset(cx, tubeEndY),
      Paint()
        ..color = const Color(0xFFFDE047)
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round,
    );

    // Two male gametes travelling
    if (t < 0.65) {
      final g1y = h * (0.16 + 0.42 * (t / 0.65));
      final g2y = h * (0.13 + 0.42 * (t / 0.65));
      canvas.drawCircle(Offset(cx - 1, g1y), 4, Paint()..color = const Color(0xFF38BDF8));
      canvas.drawCircle(Offset(cx + 1, g2y), 4, Paint()..color = const Color(0xFF38BDF8));
    } else if (t < 0.78) {
      final p = ((t - 0.65) / 0.13).clamp(0.0, 1.0);
      canvas.drawCircle(
        Offset(cx, h * (0.60 + 0.10 * p)),
        4.2,
        Paint()..color = const Color(0xFF38BDF8),
      );
    }

    if (showLabels) {
      drawSimLabel(canvas, 'Pollen Grain', Offset(cx + 68, h * 0.11), color: const Color(0xFFFBBF24));
      drawSimLabel(canvas, 'Pollen Tube', Offset(cx - 64, h * 0.34), color: const Color(0xFFFDE047));
      drawSimLabel(canvas, zygote ? 'Zygote (2n)' : 'Egg (n)', Offset(cx + 88, h * 0.59), color: const Color(0xFFF472B6));
      drawSimLabel(canvas, fused ? 'PEN (3n)' : 'Polar Nuclei (2n)', Offset(cx + 96, h * 0.70), color: const Color(0xFFFBBF24));
      drawSimLabel(canvas, 'Antipodals', Offset(cx - 86, h * 0.80), color: const Color(0xFF60A5FA));
      drawSimLabel(canvas, 'Ovary', Offset(cx - 94, h * 0.64), color: accent);
    }
  }

  @override
  bool shouldRepaint(covariant DoubleFertPainter old) =>
      old.t != t || old.showLabels != showLabels;
}

class MenstrualCyclePainter extends CustomPainter {
  final double day;
  final bool showLabels;
  MenstrualCyclePainter({required this.day, required this.showLabels});

  @override
  void paint(Canvas canvas, Size size) {
    final left = 26.0;
    final right = size.width - 14;
    final w = right - left;
    final top = 24.0;
    final mid = size.height * 0.66;
    final bottom = size.height - 24;

    double xFor(double d) => left + ((d - 1) / 27.0) * w;

    // Axes & phases
    canvas.drawRect(Rect.fromLTRB(left, top, xFor(5), mid), Paint()..color = const Color(0x33EF4444));
    canvas.drawRect(Rect.fromLTRB(xFor(13.2), top, xFor(14.8), mid), Paint()..color = const Color(0x33FBBF24));
    canvas.drawLine(Offset(left, mid), Offset(right, mid), Paint()..color = Colors.white24);
    canvas.drawLine(Offset(left, bottom), Offset(right, bottom), Paint()..color = Colors.white24);

    void drawCurve(double Function(double d) fn, Color c) {
      final path = Path();
      for (int i = 0; i <= 108; i++) {
        final d = 1.0 + i * 27.0 / 108.0;
        final x = xFor(d);
        final y = mid - fn(d).clamp(0.0, 1.0) * (mid - top - 8);
        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = c
          ..strokeWidth = 2.2
          ..style = PaintingStyle.stroke,
      );
    }

    // Approximate NCERT hormone profiles (normalised 0..1)
    double lh(double d) => 0.14 + 0.82 * math.exp(-math.pow((d - 14) / 1.15, 2));
    double fsh(double d) => 0.25 + 0.34 * math.exp(-math.pow((d - 14) / 1.8, 2)) + 0.12 * math.exp(-math.pow((d - 5) / 3.0, 2));
    double est(double d) => 0.16 + 0.56 * math.exp(-math.pow((d - 12.6) / 2.8, 2)) + 0.28 * math.exp(-math.pow((d - 21.5) / 3.5, 2));
    double prog(double d) => 0.08 + 0.72 * math.exp(-math.pow((d - 21.2) / 4.2, 2));

    drawCurve(lh, const Color(0xFFF59E0B));
    drawCurve(fsh, const Color(0xFF38BDF8));
    drawCurve(est, const Color(0xFFF472B6));
    drawCurve(prog, const Color(0xFF22C55E));

    // Uterine lining thickness bar
    final endoPath = Path()..moveTo(left, bottom);
    for (int i = 0; i <= 54; i++) {
      final d = 1.0 + i * 27.0 / 54.0;
      double th;
      if (d <= 5) {
        th = 0.7 - (d / 5.0) * 0.55;
      } else if (d <= 14) {
        th = 0.15 + ((d - 5) / 9.0) * 0.45;
      } else {
        th = 0.60 + 0.35 * math.sin(((d - 14) / 14.0) * math.pi);
      }
      endoPath.lineTo(xFor(d), bottom - th * (bottom - mid - 12));
    }
    endoPath.lineTo(right, bottom);
    endoPath.close();
    canvas.drawPath(endoPath, Paint()..color = const Color(0x66EF4444));

    // Active Day vertical cursor
    final cx = xFor(day);
    canvas.drawLine(
      Offset(cx, top - 6),
      Offset(cx, bottom + 2),
      Paint()..color = Colors.white..strokeWidth = 1.6,
    );

    if (showLabels) {
      drawSimLabel(canvas, 'LH', Offset(xFor(14) + 18, top + 6), color: const Color(0xFFF59E0B), fontSize: 9.5);
      drawSimLabel(canvas, 'FSH', Offset(xFor(6), top + 28), color: const Color(0xFF38BDF8), fontSize: 9.5);
      drawSimLabel(canvas, 'Estrogen', Offset(xFor(11.5), mid - 46), color: const Color(0xFFF472B6), fontSize: 9.5);
      drawSimLabel(canvas, 'Progesterone', Offset(xFor(22), top + 12), color: const Color(0xFF22C55E), fontSize: 9.5);
      drawSimLabel(canvas, 'Day ${day.round()}', Offset(cx, top - 13), color: Colors.white, fontSize: 10);
      drawSimLabel(canvas, 'Endometrium', Offset(left + 44, bottom - 10), color: const Color(0xFFFCA5A5), fontSize: 9);
      drawSimLabel(canvas, '1', Offset(left, bottom + 10), color: Colors.white54, fontSize: 9);
      drawSimLabel(canvas, '14 (Ovulation)', Offset(xFor(14), bottom + 10), color: const Color(0xFFFBBF24), fontSize: 9);
      drawSimLabel(canvas, '28', Offset(right, bottom + 10), color: Colors.white54, fontSize: 9);
    }
  }

  @override
  bool shouldRepaint(covariant MenstrualCyclePainter old) =>
      old.day != day || old.showLabels != showLabels;
}

class DnaReplicationPainter extends CustomPainter {
  final double t;
  final bool showLabels;
  final Color accent;
  DnaReplicationPainter({required this.t, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cy = h * 0.50;
    final forkX = w * (0.48 + 0.14 * math.sin(t * 2 * math.pi * 0.5).abs());

    // Parental duplex (right of fork)
    final pTop = Path();
    final pBot = Path();
    for (double x = forkX; x <= w - 20; x += 4) {
      final ph = (x - forkX) * 0.09 + t * 4;
      final dy = math.sin(ph) * 18;
      if (x == forkX) {
        pTop.moveTo(x, cy + dy);
        pBot.moveTo(x, cy - dy);
      } else {
        pTop.lineTo(x, cy + dy);
        pBot.lineTo(x, cy - dy);
      }
      if (((x - forkX) ~/ 4) % 3 == 0) {
        canvas.drawLine(Offset(x, cy + dy), Offset(x, cy - dy), Paint()..color = Colors.white24..strokeWidth = 1.5);
      }
    }
    canvas.drawPath(pTop, Paint()..color = const Color(0xFF38BDF8)..strokeWidth = 3..style = PaintingStyle.stroke);
    canvas.drawPath(pBot, Paint()..color = const Color(0xFF38BDF8)..strokeWidth = 3..style = PaintingStyle.stroke);

    // Opened template strands (left of fork)
    canvas.drawLine(Offset(20, cy - 52), Offset(forkX, cy), Paint()..color = const Color(0xFF38BDF8)..strokeWidth = 3);
    canvas.drawLine(Offset(20, cy + 52), Offset(forkX, cy), Paint()..color = const Color(0xFF38BDF8)..strokeWidth = 3);

    // Leading strand (continuous 5'->3' toward fork)
    final leadEndX = 24 + (forkX - 38) * ((t * 1.1) % 1.0);
    final leadEndY = cy - 42 * (1 - (leadEndX - 24) / (forkX - 24));
    drawSimArrow(
      canvas,
      Offset(24, cy - 42),
      Offset(leadEndX, leadEndY),
      Paint()..color = accent..strokeWidth = 3.2,
    );

    // Lagging strand (Okazaki fragments synthesized away from fork)
    for (int i = 0; i < 3; i++) {
      final frac = ((t + i * 0.33) % 1.0);
      final fx1 = forkX - 18 - i * 44;
      if (fx1 < 35) continue;
      final fx2 = fx1 - 32 * frac;
      final fy1 = cy + 42 * ((forkX - fx1) / (forkX - 20));
      final fy2 = cy + 42 * ((forkX - fx2) / (forkX - 20));
      drawSimArrow(
        canvas,
        Offset(fx1, fy1),
        Offset(fx2, fy2),
        Paint()..color = const Color(0xFFF59E0B)..strokeWidth = 3.0,
        head: 6,
      );
    }

    // Helicase enzyme at fork
    canvas.drawCircle(Offset(forkX, cy), 14, Paint()..color = const Color(0xFFEF4444));
    if (showLabels) {
      drawSimLabel(canvas, 'H', Offset(forkX, cy), color: Colors.white, fontSize: 11);
      drawSimLabel(canvas, 'Helicase', Offset(forkX + 4, cy - 26), color: const Color(0xFFFCA5A5));
      drawSimLabel(canvas, "Leading (5'→3')", Offset(w * 0.25, cy - 66), color: accent);
      drawSimLabel(canvas, 'Okazaki Fragments', Offset(w * 0.28, cy + 70), color: const Color(0xFFFBBF24));
      drawSimLabel(canvas, 'Parental DNA', Offset(w * 0.80, cy - 34), color: const Color(0xFF38BDF8));
    }
  }

  @override
  bool shouldRepaint(covariant DnaReplicationPainter old) =>
      old.t != t || old.showLabels != showLabels;
}

class TranscriptionPainter extends CustomPainter {
  final double t;
  final bool showLabels;
  final Color accent;
  TranscriptionPainter({required this.t, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final cy = size.height * 0.50;
    final polX = 64 + (w - 128) * t;
    const bases = ['A', 'T', 'G', 'C', 'A', 'A', 'C', 'T', 'G', 'A'];
    const rna = ['U', 'A', 'C', 'G', 'U', 'U', 'G', 'A', 'C', 'U'];

    // DNA double strand with local transcription bubble
    for (double x = 22; x < w - 22; x += 6) {
      final dist = (x - polX).abs();
      final open = math.max(0.0, 1.0 - dist / 58.0) * 26;
      canvas.drawCircle(Offset(x, cy - 12 - open), 2.0, Paint()..color = const Color(0xFF38BDF8));
      canvas.drawCircle(Offset(x, cy + 12 + open), 2.0, Paint()..color = const Color(0xFF60A5FA));
    }

    // RNA Polymerase oval
    canvas.drawOval(
      Rect.fromCenter(center: Offset(polX, cy), width: 66, height: 48),
      Paint()..color = accent.withValues(alpha: 0.28),
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(polX, cy), width: 66, height: 48),
      Paint()..color = accent..strokeWidth = 2..style = PaintingStyle.stroke,
    );

    // Growing mRNA tail
    final rnaPath = Path()..moveTo(polX - 8, cy + 8);
    for (double x = polX - 8; x >= 24; x -= 6) {
      final wave = math.sin((x - polX) * 0.14) * 5;
      rnaPath.lineTo(x, cy + 56 + wave);
    }
    canvas.drawPath(
      rnaPath,
      Paint()..color = const Color(0xFFF59E0B)..strokeWidth = 3..style = PaintingStyle.stroke,
    );

    // Base letters along bubble
    final step = (w - 80) / bases.length;
    for (int i = 0; i < bases.length; i++) {
      final bx = 40 + i * step;
      drawSimLabel(canvas, bases[i], Offset(bx, cy - 42), color: const Color(0xFF93C5FD), fontSize: 10);
      if (bx < polX) {
        drawSimLabel(canvas, rna[i], Offset(bx, cy + 72), color: const Color(0xFFFBBF24), fontSize: 10);
      }
    }

    if (showLabels) {
      drawSimLabel(canvas, 'RNA Pol', Offset(polX, cy), color: Colors.white, fontSize: 10);
      drawSimLabel(canvas, "Coding Strand (5'→3')", Offset(w * 0.5, cy - 64), color: const Color(0xFF38BDF8));
      drawSimLabel(canvas, "mRNA Transcript (5'→3')", Offset(w * 0.35, cy + 92), color: const Color(0xFFFBBF24));
    }
  }

  @override
  bool shouldRepaint(covariant TranscriptionPainter old) =>
      old.t != t || old.showLabels != showLabels;
}

class LacOperonPainter extends CustomPainter {
  final double t;
  final bool lactoseOn;
  final bool showLabels;
  final Color accent;
  LacOperonPainter({required this.t, required this.lactoseOn, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final y = size.height * 0.62;
    final boxes = [
      ('p', 0.08, 0.14, const Color(0xFF64748B)),
      ('i', 0.16, 0.25, const Color(0xFFA855F7)),
      ('p', 0.29, 0.35, const Color(0xFF64748B)),
      ('o', 0.37, 0.46, const Color(0xFFEF4444)),
      ('lacZ', 0.48, 0.62, accent),
      ('lacY', 0.64, 0.77, const Color(0xFF38BDF8)),
      ('lacA', 0.79, 0.92, const Color(0xFFF59E0B)),
    ];

    // DNA backbone
    canvas.drawLine(Offset(w * 0.05, y), Offset(w * 0.95, y), Paint()..color = Colors.white54..strokeWidth = 3);

    for (final (lbl, x1, x2, col) in boxes) {
      final r = RRect.fromRectAndRadius(
        Rect.fromLTRB(w * x1, y - 16, w * x2, y + 16),
        const Radius.circular(6),
      );
      canvas.drawRRect(r, Paint()..color = col);
      drawSimLabel(canvas, lbl, Offset(w * (x1 + x2) / 2, y), color: Colors.black, fontSize: 10);
    }

    if (lactoseOn) {
      // Inactive repressor bound to inducer
      final rx = w * 0.26;
      final ry = y - 62;
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(rx, ry), width: 34, height: 22), const Radius.circular(8)),
        Paint()..color = const Color(0xFF64748B),
      );
      canvas.drawCircle(Offset(rx + 18, ry), 7, Paint()..color = const Color(0xFFFBBF24));
      if (showLabels) {
        drawSimLabel(canvas, 'Inducer + Inactive Repressor', Offset(rx + 10, ry - 22), color: const Color(0xFFFBBF24), fontSize: 9.5);
      }
      // RNA polymerase moving across lacZ, lacY, lacA
      final polX = w * (0.34 + 0.56 * t);
      canvas.drawOval(
        Rect.fromCenter(center: Offset(polX, y - 28), width: 38, height: 22),
        Paint()..color = accent,
      );
      drawSimArrow(
        canvas,
        Offset(w * 0.48, y + 40),
        Offset(w * (0.48 + 0.44 * t), y + 40),
        Paint()..color = accent..strokeWidth = 3,
      );
      if (showLabels) {
        drawSimLabel(canvas, 'Polycistronic mRNA (ON)', Offset(w * 0.70, y + 58), color: accent);
      }
    } else {
      // Active repressor sitting directly on operator (o)
      final ox = w * 0.415;
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(ox, y - 30), width: 36, height: 26), const Radius.circular(8)),
        Paint()..color = const Color(0xFFEF4444),
      );
      if (showLabels) {
        drawSimLabel(canvas, 'Repressor BLOCKS RNA Pol', Offset(ox + 18, y - 58), color: const Color(0xFFFCA5A5), fontSize: 10);
        drawSimLabel(canvas, 'No Transcription (OFF)', Offset(w * 0.70, y + 44), color: const Color(0xFFEF4444));
      }
    }
  }

  @override
  bool shouldRepaint(covariant LacOperonPainter old) =>
      old.t != t || old.lactoseOn != lactoseOn || old.showLabels != showLabels;
}

class PcrPainter extends CustomPainter {
  final double t;
  final int cycles;
  final bool showLabels;
  final Color accent;
  PcrPainter({required this.t, required this.cycles, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final cy = size.height * 0.50;
    final phase = (t * 3).floor(); // 0=Denat, 1=Anneal, 2=Extend
    final sub = (t * 3) - phase;
    final temp = phase == 0 ? 94 : (phase == 1 ? 54 : 72);
    final stageName = phase == 0 ? 'DENATURATION' : (phase == 1 ? 'ANNEALING' : 'EXTENSION');
    final stageColor = phase == 0 ? const Color(0xFFEF4444) : (phase == 1 ? const Color(0xFF38BDF8) : accent);

    final sep = phase == 0 ? 24 * sub : 24.0;
    canvas.drawLine(Offset(w * 0.16, cy - 10 - sep), Offset(w * 0.84, cy - 10 - sep), Paint()..color = Colors.white70..strokeWidth = 3.2);
    canvas.drawLine(Offset(w * 0.16, cy + 10 + sep), Offset(w * 0.84, cy + 10 + sep), Paint()..color = Colors.white70..strokeWidth = 3.2);

    if (phase >= 1) {
      // Primers
      final pLen = phase == 1 ? 26 * sub : 26.0;
      canvas.drawLine(Offset(w * 0.16, cy - 22), Offset(w * 0.16 + pLen, cy - 22), Paint()..color = const Color(0xFFF59E0B)..strokeWidth = 3.2);
      canvas.drawLine(Offset(w * 0.84, cy + 22), Offset(w * 0.84 - pLen, cy + 22), Paint()..color = const Color(0xFFF59E0B)..strokeWidth = 3.2);
    }
    if (phase == 2) {
      // Taq polymerase extension
      final ext = (w * 0.68) * sub;
      drawSimArrow(canvas, Offset(w * 0.16, cy - 22), Offset(w * 0.16 + ext, cy - 22), Paint()..color = accent..strokeWidth = 3);
      drawSimArrow(canvas, Offset(w * 0.84, cy + 22), Offset(w * 0.84 - ext, cy + 22), Paint()..color = accent..strokeWidth = 3);
      canvas.drawCircle(Offset(w * 0.16 + ext, cy - 22), 7, Paint()..color = const Color(0xFF22C55E));
      canvas.drawCircle(Offset(w * 0.84 - ext, cy + 22), 7, Paint()..color = const Color(0xFF22C55E));
    }

    final copies = math.pow(2, cycles).toInt();
    drawSimLabel(canvas, '$stageName · $temp°C', Offset(w * 0.5, 24), color: stageColor, fontSize: 12);
    if (showLabels) {
      drawSimLabel(canvas, 'After $cycles cycles: 2^$cycles = $copies copies', Offset(w * 0.5, size.height - 20), color: Colors.white70, fontSize: 11);
    }
  }

  @override
  bool shouldRepaint(covariant PcrPainter old) =>
      old.t != t || old.cycles != cycles || old.showLabels != showLabels;
}

class EcoPyramidPainter extends CustomPainter {
  final String mode;
  final double producerEnergy;
  final bool showLabels;
  final Color accent;
  EcoPyramidPainter({required this.mode, required this.producerEnergy, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final top = 26.0;
    final levelH = (size.height - 52) / 4;
    final inverted = mode == 'Biomass';
    final widths = inverted
        ? [0.76, 0.58, 0.40, 0.24]
        : [0.22, 0.40, 0.60, 0.82];
    final colors = [
      const Color(0xFFEF4444),
      const Color(0xFFF59E0B),
      const Color(0xFF38BDF8),
      accent,
    ];
    final e = producerEnergy;
    final labels = mode == 'Energy'
        ? [
            'T4 Top Carnivore · ${(e * 0.001).toStringAsFixed(0)} J',
            'T3 Carnivore · ${(e * 0.01).toStringAsFixed(0)} J',
            'T2 Herbivore · ${(e * 0.1).toStringAsFixed(0)} J',
            'T1 Producer · ${e.toStringAsFixed(0)} J',
          ]
        : mode == 'Biomass'
            ? [
                'T4 Apex Fish (Sea Pyramid)',
                'T3 Large Zooplankton',
                'T2 Zooplankton (Larger biomass)',
                'T1 Phytoplankton (Inverted!)',
              ]
            : [
                'T4 Top Predator (1–3)',
                'T3 Carnivores (50)',
                'T2 Herbivores (1000)',
                'T1 Grass Producers (Millions)',
              ];

    for (int i = 0; i < 4; i++) {
      final wTop = size.width * widths[i];
      final y1 = top + i * levelH;
      final r = RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, y1 + levelH / 2), width: wTop, height: levelH - 6),
        const Radius.circular(8),
      );
      canvas.drawRRect(r, Paint()..color = colors[i].withValues(alpha: 0.82));
      if (showLabels) {
        drawSimLabel(canvas, labels[i], Offset(cx, y1 + levelH / 2), color: Colors.black, fontSize: 10.2);
      }
    }
    drawSimLabel(
      canvas,
      mode == 'Biomass' ? 'Sea Biomass Pyramid (Inverted)' : 'Pyramid of $mode (Upright)',
      Offset(cx, 12),
      color: accent,
      fontSize: 11,
    );
  }

  @override
  bool shouldRepaint(covariant EcoPyramidPainter old) =>
      old.mode != mode || old.producerEnergy != producerEnergy || old.showLabels != showLabels;
}

/// ────────────────────────── CHEMISTRY PAINTERS (6) ──────────────────────────

class ColligativePainter extends CustomPainter {
  final double molality;
  final double iFactor;
  final bool showLabels;
  final Color accent;
  ColligativePainter({required this.molality, required this.iFactor, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final left = 36.0;
    final right = size.width - 18;
    final top = 28.0;
    final bottom = size.height - 28;
    canvas.drawLine(Offset(left, bottom), Offset(right, bottom), Paint()..color = Colors.white38);
    canvas.drawLine(Offset(left, top), Offset(left, bottom), Paint()..color = Colors.white38);

    // Pure solvent curve
    final pure = Path()
      ..moveTo(left + 12, bottom - 12)
      ..quadraticBezierTo(left + (right - left) * 0.55, bottom - 30, right - 26, top + 14);
    canvas.drawPath(pure, Paint()..color = const Color(0xFF38BDF8)..strokeWidth = 2.6..style = PaintingStyle.stroke);

    // Lowered solution curve proportional to i * m
    final drop = (iFactor * molality) * 5.0;
    final sol = Path()
      ..moveTo(left + 12, (bottom - 12 + drop * 0.45).clamp(top, bottom))
      ..quadraticBezierTo(
        left + (right - left) * 0.55,
        (bottom - 30 + drop).clamp(top, bottom),
        right - 14,
        (top + 14 + drop).clamp(top, bottom - 20),
      );
    canvas.drawPath(sol, Paint()..color = const Color(0xFFF59E0B)..strokeWidth = 2.6..style = PaintingStyle.stroke);

    // 1 atm line
    final atmY = top + 36;
    canvas.drawLine(Offset(left, atmY), Offset(right, atmY), Paint()..color = Colors.white30..strokeWidth = 1.2);

    final dtb = iFactor * 0.52 * molality;
    final dtf = iFactor * 1.86 * molality;
    if (showLabels) {
      drawSimLabel(canvas, '1 atm', Offset(left + 20, atmY - 9), color: Colors.white54, fontSize: 9);
      drawSimLabel(canvas, 'Pure Solvent', Offset(right - 68, top + 20), color: const Color(0xFF38BDF8), fontSize: 9.5);
      drawSimLabel(canvas, 'Solution (i·m=${(iFactor * molality).toStringAsFixed(1)})', Offset(right - 78, bottom - 22), color: const Color(0xFFF59E0B), fontSize: 9.5);
      drawSimLabel(canvas, 'ΔTb = +${dtb.toStringAsFixed(2)} K   |   ΔTf = −${dtf.toStringAsFixed(2)} K', Offset(size.width / 2, 14), color: accent, fontSize: 10.5);
      drawSimLabel(canvas, 'Temperature (K)', Offset(size.width / 2, size.height - 12), color: Colors.white54, fontSize: 9.5);
    }
  }

  @override
  bool shouldRepaint(covariant ColligativePainter old) =>
      old.molality != molality || old.iFactor != iFactor || old.showLabels != showLabels;
}

class DaniellCellPainter extends CustomPainter {
  final double t;
  final bool showLabels;
  final Color accent;
  DaniellCellPainter({required this.t, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    // Left beaker (ZnSO4) & Right beaker (CuSO4)
    final b1 = Rect.fromLTWH(w * 0.08, h * 0.42, w * 0.34, h * 0.44);
    final b2 = Rect.fromLTWH(w * 0.58, h * 0.42, w * 0.34, h * 0.44);
    canvas.drawRRect(RRect.fromRectAndRadius(b1, const Radius.circular(8)), Paint()..color = const Color(0x3394A3B8));
    canvas.drawRRect(RRect.fromRectAndRadius(b2, const Radius.circular(8)), Paint()..color = const Color(0x4438BDF8));
    canvas.drawRRect(RRect.fromRectAndRadius(b1, const Radius.circular(8)), Paint()..color = Colors.white54..style = PaintingStyle.stroke..strokeWidth = 1.6);
    canvas.drawRRect(RRect.fromRectAndRadius(b2, const Radius.circular(8)), Paint()..color = Colors.white54..style = PaintingStyle.stroke..strokeWidth = 1.6);

    // Electrodes
    canvas.drawRect(Rect.fromLTWH(w * 0.16, h * 0.32, 18, h * 0.44), Paint()..color = const Color(0xFF94A3B8));
    canvas.drawRect(Rect.fromLTWH(w * 0.78, h * 0.32, 18, h * 0.44), Paint()..color = const Color(0xFFEA580C));

    // External wire & Voltmeter
    final wire = Paint()..color = accent..strokeWidth = 2.4..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(w * 0.19, h * 0.32), Offset(w * 0.19, h * 0.16), wire);
    canvas.drawLine(Offset(w * 0.19, h * 0.16), Offset(w * 0.81, h * 0.16), wire);
    canvas.drawLine(Offset(w * 0.81, h * 0.16), Offset(w * 0.81, h * 0.32), wire);
    canvas.drawCircle(Offset(w * 0.50, h * 0.16), 20, Paint()..color = const Color(0xFF17191F));
    canvas.drawCircle(Offset(w * 0.50, h * 0.16), 20, wire);
    drawSimLabel(canvas, '1.10V', Offset(w * 0.50, h * 0.16), color: accent, fontSize: 9.5);

    // Animated electrons moving left -> right
    for (int i = 0; i < 4; i++) {
      final ex = w * (0.19 + ((t + i * 0.25) % 1.0) * 0.62);
      canvas.drawCircle(Offset(ex, h * 0.16), 4, Paint()..color = const Color(0xFFFDE047));
    }

    // Salt bridge (U-tube)
    final sb = Paint()..color = const Color(0xFF475569)..strokeWidth = 14..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.36, h * 0.58)
        ..lineTo(w * 0.36, h * 0.34)
        ..lineTo(w * 0.64, h * 0.34)
        ..lineTo(w * 0.64, h * 0.58),
      sb,
    );
    // Moving K+ (right) and Cl- (left)
    final kx = w * (0.50 + 0.13 * t);
    final clx = w * (0.50 - 0.13 * t);
    canvas.drawCircle(Offset(kx, h * 0.34), 4.5, Paint()..color = const Color(0xFF22C55E));
    canvas.drawCircle(Offset(clx, h * 0.34), 4.5, Paint()..color = const Color(0xFFF472B6));

    if (showLabels) {
      drawSimLabel(canvas, 'Zn (−) Anode', Offset(w * 0.23, h * 0.91), color: Colors.white70, fontSize: 9.5);
      drawSimLabel(canvas, 'Cu (+) Cathode', Offset(w * 0.77, h * 0.91), color: const Color(0xFFFDBA74), fontSize: 9.5);
      drawSimLabel(canvas, 'e⁻ flow →', Offset(w * 0.33, h * 0.08), color: const Color(0xFFFDE047), fontSize: 9.5);
      drawSimLabel(canvas, 'Salt Bridge (KCl)', Offset(w * 0.50, h * 0.28), color: Colors.white70, fontSize: 9.2);
    }
  }

  @override
  bool shouldRepaint(covariant DaniellCellPainter old) =>
      old.t != t || old.showLabels != showLabels;
}

class KineticsPainter extends CustomPainter {
  final String mode;
  final double k;
  final bool showLabels;
  final Color accent;
  KineticsPainter({required this.mode, required this.k, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final left = 36.0;
    final right = size.width - 18;
    final top = 28.0;
    final bottom = size.height - 28;
    canvas.drawLine(Offset(left, bottom), Offset(right, bottom), Paint()..color = Colors.white38);
    canvas.drawLine(Offset(left, top), Offset(left, bottom), Paint()..color = Colors.white38);

    final path = Path();
    const tMax = 4.0;
    for (int i = 0; i <= 100; i++) {
      final tm = (i / 100.0) * tMax;
      final r = switch (mode) {
        'Zero Order' => (1.0 - k * 0.25 * tm).clamp(0.0, 1.0),
        'Second Order' => 1.0 / (1.0 + k * tm),
        _ => math.exp(-k * tm),
      };
      final x = left + (tm / tMax) * (right - left);
      final y = bottom - r * (bottom - top - 8);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, Paint()..color = accent..strokeWidth = 2.8..style = PaintingStyle.stroke);

    // 0.5 [R]0 dashed line
    final halfY = bottom - 0.5 * (bottom - top - 8);
    canvas.drawLine(Offset(left, halfY), Offset(right, halfY), Paint()..color = const Color(0xFFF59E0B)..strokeWidth = 1.1);

    final tHalf = switch (mode) {
      'Zero Order' => 0.5 / (k * 0.25),
      'Second Order' => 1.0 / k,
      _ => 0.693 / k,
    };

    if (showLabels) {
      drawSimLabel(canvas, '$mode  ·  t½ = ${tHalf.toStringAsFixed(2)} s', Offset(size.width / 2, 14), color: accent, fontSize: 11);
      drawSimLabel(canvas, '0.5 [R]₀', Offset(left + 26, halfY - 9), color: const Color(0xFFFBBF24), fontSize: 9);
      drawSimLabel(canvas, 'Time (s)', Offset(size.width / 2, size.height - 12), color: Colors.white54, fontSize: 9.5);
      drawSimLabel(canvas, '[R]', Offset(18, top + 12), color: Colors.white54, fontSize: 9.5);
    }
  }

  @override
  bool shouldRepaint(covariant KineticsPainter old) =>
      old.mode != mode || old.k != k || old.showLabels != showLabels;
}

class ArrheniusPainter extends CustomPainter {
  final bool catalystOn;
  final bool showLabels;
  final Color accent;
  ArrheniusPainter({required this.catalystOn, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final left = 32.0;
    final right = size.width - 18;
    final w = right - left;
    final ry = size.height * 0.56;
    final py = size.height * 0.74;

    canvas.drawLine(Offset(left, size.height - 22), Offset(right, size.height - 22), Paint()..color = Colors.white38);
    canvas.drawLine(Offset(left, 20), Offset(left, size.height - 22), Paint()..color = Colors.white38);

    Path buildCurve(double peakY) {
      return Path()
        ..moveTo(left + w * 0.05, ry)
        ..cubicTo(left + w * 0.25, ry, left + w * 0.30, peakY, left + w * 0.45, peakY)
        ..cubicTo(left + w * 0.62, peakY, left + w * 0.68, py, left + w * 0.92, py);
    }

    canvas.drawPath(
      buildCurve(32),
      Paint()..color = const Color(0xFFEF4444)..strokeWidth = catalystOn ? 1.8 : 3.0..style = PaintingStyle.stroke,
    );
    if (catalystOn) {
      canvas.drawPath(
        buildCurve(82),
        Paint()..color = accent..strokeWidth = 3.0..style = PaintingStyle.stroke,
      );
    }

    if (showLabels) {
      drawSimLabel(canvas, 'Reactants', Offset(left + w * 0.14, ry - 12), color: Colors.white70, fontSize: 9.5);
      drawSimLabel(canvas, 'Products', Offset(left + w * 0.80, py - 12), color: Colors.white70, fontSize: 9.5);
      drawSimLabel(canvas, 'Uncatalysed Ea', Offset(left + w * 0.46, 20), color: const Color(0xFFFCA5A5), fontSize: 9.5);
      if (catalystOn) {
        drawSimLabel(canvas, 'Catalysed Ea (Lower!)', Offset(left + w * 0.46, 70), color: accent, fontSize: 9.8);
      }
      drawSimLabel(canvas, 'Reaction Coordinate →', Offset(size.width / 2, size.height - 10), color: Colors.white54, fontSize: 9.5);
    }
  }

  @override
  bool shouldRepaint(covariant ArrheniusPainter old) =>
      old.catalystOn != catalystOn || old.showLabels != showLabels;
}

class CoordGeom3DPainter extends CustomPainter {
  final String mode;
  final double angleDeg;
  final bool showLabels;
  final Color accent;
  CoordGeom3DPainter({required this.mode, required this.angleDeg, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2 + 6;
    const scale = 68.0;
    final rad = angleDeg * math.pi / 180.0;
    final cosA = math.cos(rad);
    final sinA = math.sin(rad);

    Offset proj(double x, double y, double z) {
      final rx = x * cosA + z * sinA;
      final rz = -x * sinA + z * cosA;
      const pitch = 0.35;
      final py = y * math.cos(pitch) - rz * math.sin(pitch);
      return Offset(cx + rx * scale, cy + py * scale);
    }

    final pts = switch (mode) {
      'Tetrahedral' => const [
          (1.0, 1.0, 1.0),
          (1.0, -1.0, -1.0),
          (-1.0, 1.0, -1.0),
          (-1.0, -1.0, 1.0),
        ].map((p) => (p.$1 * 0.62, p.$2 * 0.62, p.$3 * 0.62)).toList(),
      'Square Planar' => const [
          (1.0, 0.0, 0.0),
          (-1.0, 0.0, 0.0),
          (0.0, 0.0, 1.0),
          (0.0, 0.0, -1.0),
        ],
      _ => const [
          (1.0, 0.0, 0.0),
          (-1.0, 0.0, 0.0),
          (0.0, 1.0, 0.0),
          (0.0, -1.0, 0.0),
          (0.0, 0.0, 1.0),
          (0.0, 0.0, -1.0),
        ],
    };

    final origin = Offset(cx, cy);
    for (final (x, y, z) in pts) {
      final p = proj(x, y, z);
      canvas.drawLine(origin, p, Paint()..color = Colors.white54..strokeWidth = 2.4);
      canvas.drawCircle(p, 11, Paint()..color = accent);
      if (showLabels) {
        drawSimLabel(canvas, 'L', p, color: Colors.black, fontSize: 10);
      }
    }
    canvas.drawCircle(origin, 15, Paint()..color = const Color(0xFFF59E0B));
    drawSimLabel(canvas, 'M', origin, color: Colors.black, fontSize: 12);

    if (showLabels) {
      final angleLbl = mode == 'Tetrahedral' ? '109.5° (sp³)' : (mode == 'Square Planar' ? '90° (dsp²)' : '90° (sp³d²/d²sp³)');
      drawSimLabel(canvas, '$mode · $angleLbl', Offset(cx, 16), color: accent, fontSize: 11);
    }
  }

  @override
  bool shouldRepaint(covariant CoordGeom3DPainter old) =>
      old.mode != mode || old.angleDeg != angleDeg || old.showLabels != showLabels;
}

class SnMechanismPainter extends CustomPainter {
  final String mode;
  final double t;
  final bool showLabels;
  final Color accent;
  SnMechanismPainter({required this.mode, required this.t, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height * 0.52;
    final isSn2 = mode.startsWith('SN2');

    if (isSn2) {
      // Backside Nu- approaching from left, leaving group X- departing right
      final nuX = cx - 95 + 65 * t;
      final xPos = cx + 32 + 65 * t;
      // Umbrella flip of H substituents
      final flip = -22 + 44 * t;
      canvas.drawLine(Offset(cx, cy), Offset(cx + flip, cy - 38), Paint()..color = Colors.white70..strokeWidth = 2.2);
      canvas.drawLine(Offset(cx, cy), Offset(cx + flip, cy + 38), Paint()..color = Colors.white70..strokeWidth = 2.2);
      canvas.drawCircle(Offset(cx, cy), 14, Paint()..color = const Color(0xFF475569));
      drawSimLabel(canvas, 'C', Offset(cx, cy), color: Colors.white, fontSize: 11);

      canvas.drawCircle(Offset(nuX, cy), 12, Paint()..color = accent);
      drawSimLabel(canvas, 'OH⁻', Offset(nuX, cy), color: Colors.black, fontSize: 9);

      canvas.drawCircle(Offset(xPos, cy), 12, Paint()..color = const Color(0xFFEF4444));
      drawSimLabel(canvas, 'X⁻', Offset(xPos, cy), color: Colors.white, fontSize: 9);

      if (showLabels) {
        drawSimLabel(canvas, 'SN2: Concerted Backside Attack (Walden Inversion)', Offset(cx, 18), color: accent, fontSize: 10.5);
      }
    } else {
      // SN1: 2-step planar carbocation then attack from either face
      final step1 = t < 0.5;
      final p = step1 ? t * 2 : (t - 0.5) * 2;
      canvas.drawLine(Offset(cx, cy), Offset(cx, cy - 36), Paint()..color = Colors.white70..strokeWidth = 2.2);
      canvas.drawLine(Offset(cx, cy), Offset(cx, cy + 36), Paint()..color = Colors.white70..strokeWidth = 2.2);
      canvas.drawCircle(Offset(cx, cy), 15, Paint()..color = step1 ? const Color(0xFFF59E0B) : const Color(0xFF475569));
      drawSimLabel(canvas, step1 ? 'C⁺' : 'C', Offset(cx, cy), color: Colors.black, fontSize: 11);
      if (step1) {
        final gx = cx + 32 + 56 * p;
        canvas.drawCircle(Offset(gx, cy), 11, Paint()..color = const Color(0xFFEF4444));
        drawSimLabel(canvas, 'X⁻', Offset(gx, cy), color: Colors.white, fontSize: 9);
      } else {
        final nx = cx - 80 + 50 * p;
        canvas.drawCircle(Offset(nx, cy), 11, Paint()..color = accent);
        drawSimLabel(canvas, 'OH⁻', Offset(nx, cy), color: Colors.black, fontSize: 9);
      }
      if (showLabels) {
        drawSimLabel(
          canvas,
          step1 ? 'Step 1: Leaving group exits → Planar sp² C⁺' : 'Step 2: Nu⁻ attacks either face (Racemic)',
          Offset(cx, 18),
          color: accent,
          fontSize: 10.2,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant SnMechanismPainter old) =>
      old.mode != mode || old.t != t || old.showLabels != showLabels;
}
