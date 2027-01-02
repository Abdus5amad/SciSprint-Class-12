import 'package:material_ui/material_ui.dart';
import '../data/diagram_lab_catalog.dart';
import '../models/bio_models.dart';
import '../theme/app_theme.dart';
import '../widgets/sim_bio_chem_painters.dart';
import '../widgets/sim_physics_painters.dart';

/// Shared painter factory so both the full-screen player AND the 2-column grid
/// previews render the exact same real vector geometry.
CustomPainter buildSimulationPainter({
  required SimulationSpec spec,
  required double t,
  required bool showLabels,
  required Map<String, double> sliderValues,
  required Map<String, bool> toggleValues,
  required String mode,
}) {
  final accent = spec.subject.color;
  return switch (spec.id) {
    'bio_double_fert' => DoubleFertPainter(t: t, showLabels: showLabels, accent: accent),
    'bio_menstrual' => MenstrualCyclePainter(day: sliderValues['day'] ?? 14, showLabels: showLabels),
    'bio_dna_rep' => DnaReplicationPainter(t: t, showLabels: showLabels, accent: accent),
    'bio_transcription' => TranscriptionPainter(t: t, showLabels: showLabels, accent: accent),
    'bio_lac_operon' => LacOperonPainter(t: t, lactoseOn: toggleValues['lactose'] ?? true, showLabels: showLabels, accent: accent),
    'bio_pcr' => PcrPainter(t: t, cycles: (sliderValues['cycles'] ?? 4).round(), showLabels: showLabels, accent: accent),
    'bio_eco_pyramid' => EcoPyramidPainter(mode: mode.isEmpty ? 'Energy' : mode, producerEnergy: sliderValues['producerE'] ?? 10000, showLabels: showLabels, accent: accent),
    'chem_colligative' => ColligativePainter(molality: sliderValues['molality'] ?? 1.5, iFactor: sliderValues['iFactor'] ?? 1.0, showLabels: showLabels, accent: accent),
    'chem_daniell' => DaniellCellPainter(t: t, showLabels: showLabels, accent: accent),
    'chem_kinetics' => KineticsPainter(mode: mode.isEmpty ? 'First Order' : mode, k: sliderValues['k'] ?? 0.8, showLabels: showLabels, accent: accent),
    'chem_arrhenius' => ArrheniusPainter(catalystOn: toggleValues['catalyst'] ?? true, showLabels: showLabels, accent: accent),
    'chem_coord_geom' => CoordGeom3DPainter(mode: mode.isEmpty ? 'Octahedral' : mode, angleDeg: sliderValues['rotY'] ?? 35, showLabels: showLabels, accent: accent),
    'chem_sn1_sn2' => SnMechanismPainter(mode: mode.isEmpty ? 'SN2 (1-Step)' : mode, t: t, showLabels: showLabels, accent: accent),
    'phy_dipole' => DipoleFieldPainter(sepCm: sliderValues['sep'] ?? 6, t: t, showLabels: showLabels, accent: accent),
    'phy_capacitor' => CapacitorPainter(areaCm2: sliderValues['area'] ?? 50, distMm: sliderValues['dist'] ?? 2, kappa: sliderValues['kappa'] ?? 1, showLabels: showLabels, accent: accent),
    'phy_ohms' => OhmsLawPainter(voltage: sliderValues['voltage'] ?? 12, resistance: sliderValues['resistance'] ?? 6, t: t, showLabels: showLabels, accent: accent),
    'phy_emi' => EmiPainter(t: t, showLabels: showLabels, accent: accent),
    'phy_ac_gen' => AcGeneratorPainter(t: t, freq: sliderValues['freq'] ?? 1.0, showLabels: showLabels, accent: accent),
    'phy_optics' => ConvexLensPainter(uMag: sliderValues['u'] ?? 28, f: sliderValues['f'] ?? 10, showLabels: showLabels, accent: accent),
    'phy_ydse' => YdsePainter(wavelengthNm: sliderValues['wavelength'] ?? 550, slitMm: sliderValues['slitD'] ?? 0.5, showLabels: showLabels, accent: accent),
    'phy_logic_gates' => LogicGatePainter(gate: mode.isEmpty ? 'AND' : mode, inA: toggleValues['inA'] ?? true, inB: toggleValues['inB'] ?? false, showLabels: showLabels, accent: accent),
    _ => DipoleFieldPainter(sepCm: 6, t: t, showLabels: showLabels, accent: accent),
  };
}

/// Full-screen Interactive NCERT Science Simulation Player.
class SimulationPlayerScreen extends StatefulWidget {
  final SimulationSpec spec;

  const SimulationPlayerScreen({super.key, required this.spec});

  @override
  State<SimulationPlayerScreen> createState() => _SimulationPlayerScreenState();
}

class _SimulationPlayerScreenState extends State<SimulationPlayerScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;
  final TransformationController _zoomCtrl = TransformationController();

  late Map<String, double> _sliders;
  late Map<String, bool> _toggles;
  late String _mode;

  bool _playing = true;
  bool _showLabels = true;
  double _speed = 1.0; // 0.5x | 1.0x | 2.0x
  int _selectedComponent = 0;
  int _stepIndex = 0;

  @override
  void initState() {
    super.initState();
    _initDefaults();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5200),
    );
    if (widget.spec.hasAnimation) {
      _anim.repeat();
    } else {
      _playing = false;
    }
  }

  void _initDefaults() {
    _sliders = {for (final s in widget.spec.sliders) s.key: s.initial};
    _toggles = {for (final t in widget.spec.toggles) t.key: t.initial};
    _mode = widget.spec.modeChoices.isNotEmpty
        ? widget.spec.modeChoices.first
        : '';
  }

  @override
  void dispose() {
    _anim.dispose();
    _zoomCtrl.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _playing = !_playing;
      if (_playing) {
        _anim.duration = Duration(milliseconds: (5200 / _speed).round());
        _anim.repeat();
      } else {
        _anim.stop();
      }
    });
  }

  void _setSpeed(double s) {
    setState(() {
      _speed = s;
      _anim.duration = Duration(milliseconds: (5200 / _speed).round());
      if (_playing) _anim.repeat();
    });
  }

  void _resetAll() {
    _zoomCtrl.value = Matrix4.identity();
    setState(() {
      _initDefaults();
      _showLabels = true;
      _selectedComponent = 0;
      _stepIndex = 0;
      _speed = 1.0;
    });
    if (widget.spec.hasAnimation) {
      _anim.duration = const Duration(milliseconds: 5200);
      _anim.forward(from: 0);
      _anim.repeat();
      setState(() => _playing = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final spec = widget.spec;
    final accent = spec.subject.color;

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(spec.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            Text(
              'Ch ${spec.ncertChapter.toString().padLeft(2, '0')} · ${spec.chapterTitle}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: accent, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: _showLabels ? 'Hide labels' : 'Show labels',
            onPressed: () => setState(() => _showLabels = !_showLabels),
            icon: Icon(_showLabels ? Icons.label_rounded : Icons.label_off_outlined, color: accent),
          ),
          IconButton(
            tooltip: 'Reset simulation',
            onPressed: _resetAll,
            icon: const Icon(Icons.restart_alt_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 30),
        children: [
          // Interactive Zoomable Canvas Card
          Container(
            height: 270,
            decoration: BoxDecoration(
              color: const Color(0xFF0C0F14),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: accent.withValues(alpha: 0.35), width: 1.1),
            ),
            clipBehavior: Clip.antiAlias,
            child: InteractiveViewer(
              transformationController: _zoomCtrl,
              minScale: 0.9,
              maxScale: 3.5,
              child: RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _anim,
                  builder: (_, _) {
                    final rotOverride = spec.id == 'chem_coord_geom' && _playing
                        ? (_anim.value * 360.0)
                        : null;
                    final effSliders = rotOverride != null
                        ? {..._sliders, 'rotY': rotOverride}
                        : _sliders;
                    return CustomPaint(
                      size: const Size(double.infinity, 270),
                      painter: buildSimulationPainter(
                        spec: spec,
                        t: _anim.value,
                        showLabels: _showLabels,
                        sliderValues: effSliders,
                        toggleValues: _toggles,
                        mode: _mode,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Playback & Zoom Controls Row
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: BioColors.surfaceDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: BioColors.borderDark),
            ),
            child: Row(
              children: [
                if (spec.hasAnimation) ...[
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: accent,
                      foregroundColor: Colors.black,
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: _togglePlay,
                    icon: Icon(_playing ? Icons.pause_rounded : Icons.play_arrow_rounded, size: 18),
                    label: Text(_playing ? 'Pause' : 'Play', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
                  ),
                  const SizedBox(width: 8),
                  for (final s in [0.5, 1.0, 2.0])
                    Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: ChoiceChip(
                        label: Text('${s == 1.0 ? "1" : s}x', style: const TextStyle(fontSize: 10.5)),
                        selected: _speed == s,
                        showCheckmark: false,
                        visualDensity: VisualDensity.compact,
                        onSelected: (_) => _setSpeed(s),
                      ),
                    ),
                ] else
                  const Text(
                    'Interactive Controls Below',
                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: BioColors.textSecondaryDark),
                  ),
                const Spacer(),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Reset Zoom',
                  onPressed: () => _zoomCtrl.value = Matrix4.identity(),
                  icon: const Icon(Icons.zoom_out_map_rounded, size: 18),
                ),
              ],
            ),
          ),
          // Formula / Key Principle Banner
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: accent.withValues(alpha: 0.3)),
            ),
            child: Text(
              spec.equationOrRule,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11.8, fontWeight: FontWeight.w800, color: accent),
            ),
          ),
          // Mode Selector Chips (if any)
          if (spec.modeChoices.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final m in spec.modeChoices)
                  ChoiceChip(
                    label: Text(m, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
                    selected: _mode == m,
                    showCheckmark: false,
                    selectedColor: accent,
                    labelStyle: TextStyle(color: _mode == m ? Colors.black : Colors.white),
                    onSelected: (_) => setState(() => _mode = m),
                  ),
              ],
            ),
          ],
          // Interactive Toggles
          for (final tg in spec.toggles) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: BioColors.surfaceDark,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: BioColors.borderDark),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tg.label, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800)),
                        Text(
                          (_toggles[tg.key] ?? tg.initial) ? tg.onLabel : tg.offLabel,
                          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: accent),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _toggles[tg.key] ?? tg.initial,
                    activeThumbColor: accent,
                    onChanged: (v) => setState(() => _toggles[tg.key] = v),
                  ),
                ],
              ),
            ),
          ],
          // Interactive Parameter Sliders
          for (final sl in spec.sliders) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
              decoration: BoxDecoration(
                color: BioColors.surfaceDark,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: BioColors.borderDark),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(sl.label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                      const Spacer(),
                      Text(
                        '${(_sliders[sl.key] ?? sl.initial).toStringAsFixed(sl.max <= 10 ? 1 : 0)} ${sl.unit}',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: accent),
                      ),
                    ],
                  ),
                  Slider(
                    value: _sliders[sl.key] ?? sl.initial,
                    min: sl.min,
                    max: sl.max,
                    divisions: sl.divisions,
                    activeColor: accent,
                    onChanged: (v) => setState(() => _sliders[sl.key] = v),
                  ),
                ],
              ),
            ),
          ],
          // Live Truth Table for Logic Gates
          if (spec.id == 'phy_logic_gates') ...[
            const SizedBox(height: 12),
            _buildTruthTable(accent),
          ],
          // Tappable Component Info Panel
          const SizedBox(height: 14),
          const Text(
            'INTERACTIVE COMPONENTS',
            style: TextStyle(fontSize: 10.8, fontWeight: FontWeight.w900, letterSpacing: 0.7, color: BioColors.textSecondaryDark),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: List.generate(spec.components.length, (i) {
              final active = i == _selectedComponent;
              return ChoiceChip(
                label: Text(spec.components[i].name, style: const TextStyle(fontSize: 11.2, fontWeight: FontWeight.w700)),
                selected: active,
                showCheckmark: false,
                selectedColor: accent.withValues(alpha: 0.22),
                side: BorderSide(color: active ? accent : BioColors.borderDark),
                onSelected: (_) => setState(() => _selectedComponent = i),
              );
            }),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: BioColors.surfaceDark,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: accent.withValues(alpha: 0.3)),
            ),
            child: Text(
              spec.components[_selectedComponent].description,
              style: const TextStyle(fontSize: 13, height: 1.42),
            ),
          ),
          // Step-by-Step Learning Walkthrough
          const SizedBox(height: 14),
          Row(
            children: [
              const Text(
                'STEP-BY-STEP WALKTHROUGH',
                style: TextStyle(fontSize: 10.8, fontWeight: FontWeight.w900, letterSpacing: 0.7, color: BioColors.textSecondaryDark),
              ),
              const Spacer(),
              Text(
                '${_stepIndex + 1} / ${spec.steps.length}',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: accent),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: BioColors.surfaceDark,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: BioColors.borderDark),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  spec.steps[_stepIndex],
                  style: const TextStyle(fontSize: 13.2, height: 1.42, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: _stepIndex > 0 ? () => setState(() => _stepIndex--) : null,
                      child: const Text('Prev'),
                    ),
                    const Spacer(),
                    FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: accent, foregroundColor: Colors.black),
                      onPressed: _stepIndex < spec.steps.length - 1 ? () => setState(() => _stepIndex++) : null,
                      child: const Text('Next Step', style: TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Exam Points & Terminology
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: BioColors.warning.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: BioColors.warning.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '★ EXAM POINTS',
                  style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w900, color: BioColors.warning, letterSpacing: 0.6),
                ),
                const SizedBox(height: 6),
                for (final pt in spec.examPoints)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text('• $pt', style: const TextStyle(fontSize: 12.6, height: 1.38)),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: spec.terminology
                .map((term) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: BioColors.surfaceElevatedDark,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(term, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: accent)),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTruthTable(Color accent) {
    final gate = _mode.isEmpty ? 'AND' : _mode;
    final inA = _toggles['inA'] ?? true;
    final inB = _toggles['inB'] ?? false;
    final rows = gate == 'NOT'
        ? const [(false, false), (true, false)]
        : const [(false, false), (false, true), (true, false), (true, true)];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: BioColors.surfaceDark,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: BioColors.borderDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$gate TRUTH TABLE', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w900, color: accent, letterSpacing: 0.6)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Expanded(child: Text('A', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w900))),
              if (gate != 'NOT')
                const Expanded(child: Text('B', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w900))),
              const Expanded(child: Text('Output Y', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w900))),
            ],
          ),
          const Divider(height: 12),
          for (final (a, b) in rows)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                color: (a == inA && (gate == 'NOT' || b == inB)) ? accent.withValues(alpha: 0.20) : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Expanded(child: Text(a ? '1' : '0', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700))),
                  if (gate != 'NOT')
                    Expanded(child: Text(b ? '1' : '0', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700))),
                  Expanded(
                    child: Text(
                      LogicGatePainter.evalGate(gate, a, b) ? '1' : '0',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w900, color: accent),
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
