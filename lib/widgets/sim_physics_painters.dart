import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'sim_bio_chem_painters.dart';

/// Convert visible wavelength (400–700 nm) into an approximate RGB colour.
Color wavelengthToColor(double nm) {
  if (nm < 440) return const Color(0xFF8B5CF6);
  if (nm < 490) return const Color(0xFF3B82F6);
  if (nm < 520) return const Color(0xFF06B6D4);
  if (nm < 565) return const Color(0xFF22C55E);
  if (nm < 590) return const Color(0xFFEAB308);
  if (nm < 625) return const Color(0xFFF97316);
  return const Color(0xFFEF4444);
}

/// ─────────────────────────── PHYSICS PAINTERS (8) ───────────────────────────

class DipoleFieldPainter extends CustomPainter {
  final double sepCm;
  final double t;
  final bool showLabels;
  final Color accent;
  DipoleFieldPainter({required this.sepCm, required this.t, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final half = (sepCm / 12.0) * (size.width * 0.24) + 18;
    final qPlus = Offset(cx - half, cy);
    final qMinus = Offset(cx + half, cy);

    // Draw smooth dipole field loops originating at +q and ending at -q
    final linePaint = Paint()
      ..color = accent.withValues(alpha: 0.72)
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    for (final bend in [-84.0, -52.0, -26.0, 26.0, 52.0, 84.0]) {
      final path = Path()
        ..moveTo(qPlus.dx, qPlus.dy)
        ..cubicTo(qPlus.dx - bend * 0.2, cy + bend * 1.4, qMinus.dx + bend * 0.2, cy + bend * 1.4, qMinus.dx, qMinus.dy);
      canvas.drawPath(path, linePaint);
    }
    // Central straight line
    drawSimArrow(canvas, Offset(qPlus.dx + 14, cy), Offset(qMinus.dx - 16, cy), Paint()..color = accent..strokeWidth = 1.8);

    // Charge spheres
    canvas.drawCircle(qPlus, 15, Paint()..color = const Color(0xFFEF4444));
    canvas.drawCircle(qMinus, 15, Paint()..color = const Color(0xFF3B82F6));
    drawSimLabel(canvas, '+q', qPlus, color: Colors.white, fontSize: 11);
    drawSimLabel(canvas, '−q', qMinus, color: Colors.white, fontSize: 11);

    if (showLabels) {
      drawSimLabel(canvas, '2a = ${sepCm.toStringAsFixed(1)} cm  ·  p = q · 2a (−q → +q)', Offset(cx, 18), color: accent, fontSize: 10.5);
      drawSimLabel(canvas, 'Field lines: +q → −q', Offset(cx, size.height - 16), color: Colors.white60, fontSize: 9.5);
    }
  }

  @override
  bool shouldRepaint(covariant DipoleFieldPainter old) =>
      old.sepCm != sepCm || old.t != t || old.showLabels != showLabels;
}

class CapacitorPainter extends CustomPainter {
  final double areaCm2;
  final double distMm;
  final double kappa;
  final bool showLabels;
  final Color accent;
  CapacitorPainter({required this.areaCm2, required this.distMm, required this.kappa, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height * 0.52;
    final plateW = 80.0 + (areaCm2 / 100.0) * 110.0;
    final gap = 22.0 + (distMm / 10.0) * 66.0;

    // Dielectric block when kappa > 1
    if (kappa > 1.01) {
      canvas.drawRect(
        Rect.fromCenter(center: Offset(cx, cy), width: plateW - 8, height: gap - 4),
        Paint()..color = const Color(0xFF38BDF8).withValues(alpha: 0.25 + 0.06 * kappa),
      );
    }

    // Electric field lines
    for (int i = -3; i <= 3; i++) {
      final lx = cx + i * (plateW / 7.5);
      drawSimArrow(
        canvas,
        Offset(lx, cy - gap / 2 + 2),
        Offset(lx, cy + gap / 2 - 2),
        Paint()..color = accent.withValues(alpha: 0.72)..strokeWidth = 1.4,
        head: 5,
      );
    }

    // Plates
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, cy - gap / 2 - 5), width: plateW, height: 10), const Radius.circular(3)),
      Paint()..color = const Color(0xFFEF4444),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, cy + gap / 2 + 5), width: plateW, height: 10), const Radius.circular(3)),
      Paint()..color = const Color(0xFF3B82F6),
    );

    // Real capacitance C = kappa * eps0 * A / d (in pF)
    const eps0 = 8.854e-12;
    final cPf = (kappa * eps0 * (areaCm2 * 1e-4) / (distMm * 1e-3)) * 1e12;
    if (showLabels) {
      drawSimLabel(canvas, 'C = ${cPf.toStringAsFixed(1)} pF   (κ = ${kappa.toStringAsFixed(0)})', Offset(cx, 18), color: accent, fontSize: 11.5);
      drawSimLabel(canvas, '+Q', Offset(cx + plateW / 2 + 16, cy - gap / 2 - 5), color: const Color(0xFFFCA5A5), fontSize: 10);
      drawSimLabel(canvas, '−Q', Offset(cx + plateW / 2 + 16, cy + gap / 2 + 5), color: const Color(0xFF93C5FD), fontSize: 10);
    }
  }

  @override
  bool shouldRepaint(covariant CapacitorPainter old) =>
      old.areaCm2 != areaCm2 || old.distMm != distMm || old.kappa != kappa || old.showLabels != showLabels;
}

class OhmsLawPainter extends CustomPainter {
  final double voltage;
  final double resistance;
  final double t;
  final bool showLabels;
  final Color accent;
  OhmsLawPainter({required this.voltage, required this.resistance, required this.t, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTRB(48, 42, size.width - 48, size.height - 38);
    canvas.drawRect(rect, Paint()..color = Colors.white54..strokeWidth = 2.6..style = PaintingStyle.stroke);

    // Battery on left
    final by = rect.center.dy;
    canvas.drawLine(Offset(rect.left - 14, by - 10), Offset(rect.left + 14, by - 10), Paint()..color = const Color(0xFFEF4444)..strokeWidth = 3.2);
    canvas.drawLine(Offset(rect.left - 8, by + 6), Offset(rect.left + 8, by + 6), Paint()..color = const Color(0xFF3B82F6)..strokeWidth = 3.2);

    // Resistor zig-zag on right
    final rz = Path()..moveTo(rect.right, rect.top + 18);
    for (int i = 0; i < 6; i++) {
      final zy = rect.top + 26 + i * 16;
      rz.lineTo(rect.right + (i.isEven ? 10 : -10), zy);
    }
    rz.lineTo(rect.right, rect.bottom - 18);
    canvas.drawPath(rz, Paint()..color = const Color(0xFFF59E0B)..strokeWidth = 2.8..style = PaintingStyle.stroke);

    // Electrons drifting around loop proportional to current I = V/R
    final current = voltage / resistance;
    final power = voltage * current;
    final perim = 2 * (rect.width + rect.height);
    final offset = (t * current * 55) % perim;

    Offset pointAt(double d) {
      d %= perim;
      if (d < rect.width) return Offset(rect.left + d, rect.top);
      d -= rect.width;
      if (d < rect.height) return Offset(rect.right, rect.top + d);
      d -= rect.height;
      if (d < rect.width) return Offset(rect.right - d, rect.bottom);
      d -= rect.width;
      return Offset(rect.left, rect.bottom - d);
    }

    for (int i = 0; i < 8; i++) {
      final p = pointAt(offset + (i * perim / 8));
      canvas.drawCircle(p, 4.2, Paint()..color = accent);
    }

    if (showLabels) {
      drawSimLabel(
        canvas,
        'I = ${current.toStringAsFixed(2)} A   |   P = ${power.toStringAsFixed(1)} W',
        Offset(size.width / 2, 18),
        color: accent,
        fontSize: 11.5,
      );
      drawSimLabel(canvas, '${voltage.toStringAsFixed(0)}V', Offset(rect.left - 24, by), color: const Color(0xFFFCA5A5), fontSize: 10);
      drawSimLabel(canvas, '${resistance.toStringAsFixed(0)}Ω', Offset(rect.right + 24, by), color: const Color(0xFFFBBF24), fontSize: 10);
    }
  }

  @override
  bool shouldRepaint(covariant OhmsLawPainter old) =>
      old.voltage != voltage || old.resistance != resistance || old.t != t || old.showLabels != showLabels;
}

class EmiPainter extends CustomPainter {
  final double t;
  final bool showLabels;
  final Color accent;
  EmiPainter({required this.t, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final cy = size.height * 0.56;
    final coilX = size.width * 0.62;
    // Oscillating bar magnet
    final phase = t * 2 * math.pi;
    final magX = size.width * 0.25 + math.sin(phase) * (size.width * 0.22);
    final velocity = math.cos(phase); // proportional to dPhi/dt

    // Solenoid loops
    for (int i = 0; i < 6; i++) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(coilX + i * 14, cy), width: 20, height: 76),
        Paint()..color = const Color(0xFFF59E0B)..strokeWidth = 2.6..style = PaintingStyle.stroke,
      );
    }

    // Bar magnet
    canvas.drawRect(Rect.fromLTWH(magX - 42, cy - 14, 42, 28), Paint()..color = const Color(0xFF3B82F6));
    canvas.drawRect(Rect.fromLTWH(magX, cy - 14, 42, 28), Paint()..color = const Color(0xFFEF4444));
    drawSimLabel(canvas, 'S', Offset(magX - 21, cy), color: Colors.white, fontSize: 11);
    drawSimLabel(canvas, 'N', Offset(magX + 21, cy), color: Colors.white, fontSize: 11);

    // Galvanometer dial (top right)
    final gCenter = Offset(coilX + 35, 42);
    canvas.drawCircle(gCenter, 24, Paint()..color = const Color(0xFF17191F));
    canvas.drawCircle(gCenter, 24, Paint()..color = accent..strokeWidth = 2..style = PaintingStyle.stroke);
    final needleAng = -math.pi / 2 + velocity * 0.9;
    canvas.drawLine(
      gCenter,
      Offset(gCenter.dx + math.cos(needleAng) * 18, gCenter.dy + math.sin(needleAng) * 18),
      Paint()..color = const Color(0xFF22C55E)..strokeWidth = 2.4,
    );
    drawSimLabel(canvas, 'G', Offset(gCenter.dx, gCenter.dy + 12), color: Colors.white70, fontSize: 9);

    if (showLabels) {
      drawSimLabel(
        canvas,
        velocity.abs() < 0.12 ? 'dΦ/dt ≈ 0  →  EMF = 0' : (velocity > 0 ? 'Flux ↑  →  Induced I (+)' : 'Flux ↓  →  Induced I (−)'),
        Offset(size.width * 0.34, 24),
        color: accent,
        fontSize: 10.5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant EmiPainter old) => old.t != t || old.showLabels != showLabels;
}

class AcGeneratorPainter extends CustomPainter {
  final double t;
  final double freq;
  final bool showLabels;
  final Color accent;
  AcGeneratorPainter({required this.t, required this.freq, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final cy = size.height * 0.52;
    final theta = t * freq * 2 * math.pi;

    // Left: rotating armature between N and S poles
    final gx = size.width * 0.24;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(gx - 54, cy), width: 24, height: 64), const Radius.circular(5)), Paint()..color = const Color(0xFFEF4444));
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(gx + 54, cy), width: 24, height: 64), const Radius.circular(5)), Paint()..color = const Color(0xFF3B82F6));
    drawSimLabel(canvas, 'N', Offset(gx - 54, cy), color: Colors.white, fontSize: 11);
    drawSimLabel(canvas, 'S', Offset(gx + 54, cy), color: Colors.white, fontSize: 11);

    final halfW = 34 * math.cos(theta).abs();
    canvas.drawRect(
      Rect.fromCenter(center: Offset(gx, cy), width: math.max(6, halfW * 2), height: 48),
      Paint()..color = const Color(0xFFF59E0B)..strokeWidth = 3..style = PaintingStyle.stroke,
    );

    // Right: live sinusoidal EMF graph
    final gl = size.width * 0.50;
    final gr = size.width - 16;
    canvas.drawLine(Offset(gl, cy), Offset(gr, cy), Paint()..color = Colors.white30);
    final wave = Path();
    for (int i = 0; i <= 60; i++) {
      final frac = i / 60.0;
      final wx = gl + frac * (gr - gl);
      final wy = cy - math.sin(frac * 2 * math.pi + theta) * 48;
      if (i == 0) {
        wave.moveTo(wx, wy);
      } else {
        wave.lineTo(wx, wy);
      }
    }
    canvas.drawPath(wave, Paint()..color = accent..strokeWidth = 2.6..style = PaintingStyle.stroke);
    final curEmf = math.sin(theta);
    canvas.drawCircle(Offset(gl, cy - curEmf * 48), 5.5, Paint()..color = const Color(0xFFFDE047));

    if (showLabels) {
      drawSimLabel(canvas, 'ε = ε₀ sin(ωt) = ${curEmf.toStringAsFixed(2)} ε₀', Offset(size.width * 0.72, 18), color: accent, fontSize: 10.5);
    }
  }

  @override
  bool shouldRepaint(covariant AcGeneratorPainter old) =>
      old.t != t || old.freq != freq || old.showLabels != showLabels;
}

class ConvexLensPainter extends CustomPainter {
  final double uMag;
  final double f;
  final bool showLabels;
  final Color accent;
  ConvexLensPainter({required this.uMag, required this.f, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final ox = size.width * 0.50;
    final oy = size.height * 0.54;
    final scale = 3.2; // px per cm

    // Principal axis
    canvas.drawLine(Offset(14, oy), Offset(size.width - 14, oy), Paint()..color = Colors.white30);

    // Convex lens symbol
    final lens = Path()
      ..moveTo(ox, oy - 70)
      ..quadraticBezierTo(ox + 16, oy, ox, oy + 70)
      ..quadraticBezierTo(ox - 16, oy, ox, oy - 70);
    canvas.drawPath(lens, Paint()..color = const Color(0x3338BDF8));
    canvas.drawPath(lens, Paint()..color = const Color(0xFF38BDF8)..strokeWidth = 2..style = PaintingStyle.stroke);

    // Focus markers
    for (final dx in [-f * scale, f * scale, -2 * f * scale, 2 * f * scale]) {
      final px = ox + dx;
      if (px > 16 && px < size.width - 16) {
        canvas.drawCircle(Offset(px, oy), 3.2, Paint()..color = Colors.white70);
      }
    }

    // Object arrow
    const objH = 34.0;
    final objX = (ox - uMag * scale).clamp(20.0, ox - 8);
    drawSimArrow(canvas, Offset(objX, oy), Offset(objX, oy - objH), Paint()..color = const Color(0xFF22C55E)..strokeWidth = 2.8);

    // Thin lens formula: 1/v = 1/f + 1/u where u = -uMag
    final denom = (1.0 / f) - (1.0 / uMag);
    final virtual = denom <= 0.001;
    final v = virtual ? (-1.0 / ((1.0 / uMag) - (1.0 / f))) : (1.0 / denom);
    final m = v / (-uMag);
    final imgX = (ox + v * scale).clamp(20.0, size.width - 20);
    final imgH = (objH * m).clamp(-64.0, 64.0);

    // Principal rays
    final rayP = Paint()..color = const Color(0xFFF59E0B)..strokeWidth = 1.6;
    canvas.drawLine(Offset(objX, oy - objH), Offset(ox, oy - objH), rayP);
    if (!virtual) {
      canvas.drawLine(Offset(ox, oy - objH), Offset(imgX, oy - imgH), rayP);
      canvas.drawLine(Offset(objX, oy - objH), Offset(imgX, oy - imgH), Paint()..color = accent..strokeWidth = 1.6);
      drawSimArrow(canvas, Offset(imgX, oy), Offset(imgX, oy - imgH), Paint()..color = const Color(0xFFEF4444)..strokeWidth = 2.8);
    } else {
      drawSimArrow(canvas, Offset(imgX, oy), Offset(imgX, oy - imgH), Paint()..color = const Color(0xFFF472B6)..strokeWidth = 2.4);
      canvas.drawLine(Offset(objX, oy - objH), Offset(ox, oy), Paint()..color = accent..strokeWidth = 1.5);
    }

    if (showLabels) {
      drawSimLabel(
        canvas,
        virtual
            ? 'VIRTUAL & ERECT  ·  v = ${v.toStringAsFixed(1)} cm  ·  m = +${m.abs().toStringAsFixed(2)}'
            : 'REAL & INVERTED  ·  v = +${v.toStringAsFixed(1)} cm  ·  m = ${m.toStringAsFixed(2)}',
        Offset(size.width / 2, 16),
        color: virtual ? const Color(0xFFF472B6) : accent,
        fontSize: 10.2,
      );
      drawSimLabel(canvas, 'F', Offset(ox - f * scale, oy + 14), color: Colors.white54, fontSize: 9);
      drawSimLabel(canvas, 'F₂', Offset(ox + f * scale, oy + 14), color: Colors.white54, fontSize: 9);
    }
  }

  @override
  bool shouldRepaint(covariant ConvexLensPainter old) =>
      old.uMag != uMag || old.f != f || old.showLabels != showLabels;
}

class YdsePainter extends CustomPainter {
  final double wavelengthNm;
  final double slitMm;
  final bool showLabels;
  final Color accent;
  YdsePainter({required this.wavelengthNm, required this.slitMm, required this.showLabels, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final lightCol = wavelengthToColor(wavelengthNm);
    const D = 1.0; // screen distance 1 m
    final betaMm = (wavelengthNm * 1e-6 * D) / slitMm * 1000.0; // mm
    final screenLeft = size.width * 0.72;
    final cy = size.height * 0.52;

    // Slit barrier
    final barX = size.width * 0.24;
    final gapPx = 10 + (slitMm / 1.0) * 32;
    canvas.drawLine(Offset(barX, 26), Offset(barX, cy - gapPx / 2 - 4), Paint()..color = Colors.white54..strokeWidth = 4);
    canvas.drawLine(Offset(barX, cy - gapPx / 2 + 4), Offset(barX, cy + gapPx / 2 - 4), Paint()..color = Colors.white54..strokeWidth = 4);
    canvas.drawLine(Offset(barX, cy + gapPx / 2 + 4), Offset(barX, size.height - 24), Paint()..color = Colors.white54..strokeWidth = 4);

    // Expanding coherent arcs
    for (int r = 1; r <= 5; r++) {
      canvas.drawCircle(Offset(barX, cy - gapPx / 2), r * 26.0, Paint()..color = lightCol.withValues(alpha: 0.22)..style = PaintingStyle.stroke..strokeWidth = 1.2);
      canvas.drawCircle(Offset(barX, cy + gapPx / 2), r * 26.0, Paint()..color = lightCol.withValues(alpha: 0.22)..style = PaintingStyle.stroke..strokeWidth = 1.2);
    }

    // Real interference intensity bands I = cos^2(pi * y / beta)
    final periodPx = (betaMm * 22.0).clamp(12.0, 56.0);
    for (double y = 26; y <= size.height - 26; y += 2) {
      final dy = y - cy;
      final intensity = math.pow(math.cos(math.pi * dy / periodPx), 2).toDouble();
      canvas.drawLine(
        Offset(screenLeft, y),
        Offset(screenLeft + 44, y),
        Paint()..color = lightCol.withValues(alpha: intensity)..strokeWidth = 2.2,
      );
    }

    if (showLabels) {
      drawSimLabel(
        canvas,
        'λ = ${wavelengthNm.toStringAsFixed(0)} nm  |  d = ${slitMm.toStringAsFixed(2)} mm  |  β = ${betaMm.toStringAsFixed(2)} mm',
        Offset(size.width / 2, 14),
        color: lightCol,
        fontSize: 10.5,
      );
      drawSimLabel(canvas, 'S₁, S₂', Offset(barX - 24, cy), color: Colors.white60, fontSize: 9.5);
      drawSimLabel(canvas, 'Fringes', Offset(screenLeft + 22, size.height - 12), color: Colors.white60, fontSize: 9.5);
    }
  }

  @override
  bool shouldRepaint(covariant YdsePainter old) =>
      old.wavelengthNm != wavelengthNm || old.slitMm != slitMm || old.showLabels != showLabels;
}

class LogicGatePainter extends CustomPainter {
  final String gate;
  final bool inA;
  final bool inB;
  final bool showLabels;
  final Color accent;
  LogicGatePainter({required this.gate, required this.inA, required this.inB, required this.showLabels, required this.accent});

  static bool evalGate(String g, bool a, bool b) => switch (g) {
        'AND' => a && b,
        'OR' => a || b,
        'NAND' => !(a && b),
        'NOR' => !(a || b),
        'XOR' => a ^ b,
        'NOT' => !a,
        _ => a && b,
      };

  @override
  void paint(Canvas canvas, Size size) {
    final out = evalGate(gate, inA, inB);
    final cy = size.height * 0.50;
    final gx = size.width * 0.50;
    final colA = inA ? const Color(0xFF22C55E) : const Color(0xFF64748B);
    final colB = inB ? const Color(0xFF22C55E) : const Color(0xFF64748B);
    final colOut = out ? const Color(0xFF22C55E) : const Color(0xFFEF4444);

    // Input wires
    canvas.drawLine(Offset(46, gate == 'NOT' ? cy : cy - 26), Offset(gx - 38, gate == 'NOT' ? cy : cy - 26), Paint()..color = colA..strokeWidth = 3.5);
    if (gate != 'NOT') {
      canvas.drawLine(Offset(46, cy + 26), Offset(gx - 38, cy + 26), Paint()..color = colB..strokeWidth = 3.5);
    }
    // Output wire
    canvas.drawLine(Offset(gx + 38, cy), Offset(size.width - 46, cy), Paint()..color = colOut..strokeWidth = 3.5);

    // Gate body
    final body = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(gx, cy), width: 78, height: 68), const Radius.circular(18));
    canvas.drawRRect(body, Paint()..color = const Color(0xFF1E222B));
    canvas.drawRRect(body, Paint()..color = accent..strokeWidth = 2.4..style = PaintingStyle.stroke);
    drawSimLabel(canvas, gate, Offset(gx, cy), color: Colors.white, fontSize: 13.5);

    // Inverting bubble for NOT, NAND, NOR
    if (gate == 'NOT' || gate == 'NAND' || gate == 'NOR') {
      canvas.drawCircle(Offset(gx + 43, cy), 6, Paint()..color = accent);
    }

    // Input / Output badges
    canvas.drawCircle(Offset(40, gate == 'NOT' ? cy : cy - 26), 15, Paint()..color = colA);
    drawSimLabel(canvas, inA ? '1' : '0', Offset(40, gate == 'NOT' ? cy : cy - 26), color: Colors.black, fontSize: 12);
    if (gate != 'NOT') {
      canvas.drawCircle(Offset(40, cy + 26), 15, Paint()..color = colB);
      drawSimLabel(canvas, inB ? '1' : '0', Offset(40, cy + 26), color: Colors.black, fontSize: 12);
    }
    canvas.drawCircle(Offset(size.width - 40, cy), 17, Paint()..color = colOut);
    drawSimLabel(canvas, out ? '1' : '0', Offset(size.width - 40, cy), color: Colors.black, fontSize: 13);

    if (showLabels) {
      drawSimLabel(canvas, 'A', Offset(40, gate == 'NOT' ? cy - 24 : cy - 48), color: Colors.white70, fontSize: 10);
      if (gate != 'NOT') {
        drawSimLabel(canvas, 'B', Offset(40, cy + 48), color: Colors.white70, fontSize: 10);
      }
      drawSimLabel(canvas, 'Y = ${out ? "HIGH (1)" : "LOW (0)"}', Offset(size.width - 54, cy - 30), color: colOut, fontSize: 10);
    }
  }

  @override
  bool shouldRepaint(covariant LogicGatePainter old) =>
      old.gate != gate || old.inA != inA || old.inB != inB || old.showLabels != showLabels;
}
