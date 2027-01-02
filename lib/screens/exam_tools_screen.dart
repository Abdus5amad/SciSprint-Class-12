import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/diagram_lab_catalog.dart';
import '../data/exam_tools_data.dart';
import '../models/bio_models.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_selector.dart';
import 'simulation_player_screen.dart';

class FormulaBankScreen extends StatefulWidget {
  const FormulaBankScreen({super.key});

  @override
  State<FormulaBankScreen> createState() => _FormulaBankScreenState();
}

class _FormulaBankScreenState extends State<FormulaBankScreen> {
  BioSubject _subject = BioSubject.physics;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final items = formulaBankItems
        .where((f) => f.subject == _subject)
        .where((f) =>
            q.isEmpty ||
            f.title.toLowerCase().contains(q) ||
            f.chapter.toLowerCase().contains(q) ||
            f.formula.toLowerCase().contains(q))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Formula Bank')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SubjectSelectorBar(
            selected: _subject,
            onChanged: (s) => setState(() => _subject = s),
          ),
          const SizedBox(height: 12),
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(
              hintText: 'Search formulas or chapters...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 14),
          if (items.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('No matching formulas found.')),
              ),
            )
          else
            ...items.map((f) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            f.chapter,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: _subject.color,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            f.title,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                            decoration: BoxDecoration(
                              color: BioColors.surfaceElevatedDark,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: _subject.color.withValues(alpha: 0.35),
                              ),
                            ),
                            child: Text(
                              f.formula,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15.5,
                                color: Colors.white,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          _MetaRow('Symbols', f.symbols),
                          _MetaRow('Units', f.units),
                          _MetaRow('Condition', f.condition),
                          _MetaRow('Example', f.example),
                        ],
                      ),
                    ),
                  ),
                )),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;
  const _MetaRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: RichText(
        text: TextSpan(
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12.5),
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.white70,
              ),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}

class DiagramLabScreen extends StatefulWidget {
  const DiagramLabScreen({super.key});

  @override
  State<DiagramLabScreen> createState() => _DiagramLabScreenState();
}

class _DiagramLabScreenState extends State<DiagramLabScreen> {
  BioSubject _subject = BioSubject.biology;
  String _query = '';
  String _category = 'All';

  @override
  Widget build(BuildContext context) {
    final accent = _subject.color;
    final allSubj = simulationsForSubject(_subject);
    final categories = <String>{'All', ...allSubj.map((e) => e.category)}.toList();
    final q = _query.trim().toLowerCase();
    final sims = allSubj.where((s) {
      if (_category != 'All' && s.category != _category) return false;
      if (q.isNotEmpty) {
        return s.title.toLowerCase().contains(q) ||
            s.chapterTitle.toLowerCase().contains(q) ||
            s.category.toLowerCase().contains(q);
      }
      return true;
    }).toList(growable: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Interactive Diagram Lab')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final cols = constraints.maxWidth >= 330 ? 2 : 1;
          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SubjectSelectorBar(
                        selected: _subject,
                        onChanged: (s) => setState(() {
                          _subject = s;
                          _category = 'All';
                        }),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [accent.withValues(alpha: 0.22), BioColors.surfaceDark],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: accent.withValues(alpha: 0.35)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.play_circle_filled_rounded, color: accent, size: 22),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                '${allSubj.length} Interactive ${_subject.label} Simulations · Zoom, Animate & Explore',
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        onChanged: (v) => setState(() => _query = v),
                        decoration: InputDecoration(
                          hintText: 'Search ${_subject.label} simulations or chapters...',
                          prefixIcon: const Icon(Icons.search_rounded, size: 20),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 34,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            for (final c in categories)
                              Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: ChoiceChip(
                                  label: Text(c, style: const TextStyle(fontSize: 11)),
                                  selected: _category == c,
                                  showCheckmark: false,
                                  visualDensity: VisualDensity.compact,
                                  onSelected: (_) => setState(() => _category = c),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 28),
                sliver: SliverGrid.builder(
                  itemCount: sims.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    mainAxisExtent: cols == 2 ? 206 : 184,
                  ),
                  itemBuilder: (ctx, idx) {
                    final sim = sims[idx];
                    return RepaintBoundary(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => SimulationPlayerScreen(spec: sim),
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: BioColors.surfaceDark,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: accent.withValues(alpha: 0.28)),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Live vector mini-preview
                              Container(
                                height: 102,
                                width: double.infinity,
                                color: const Color(0xFF0B0E13),
                                child: CustomPaint(
                                  painter: buildSimulationPainter(
                                    spec: sim,
                                    t: 0.45,
                                    showLabels: false,
                                    sliderValues: {for (final s in sim.sliders) s.key: s.initial},
                                    toggleValues: {for (final t in sim.toggles) t.key: t.initial},
                                    mode: sim.modeChoices.isNotEmpty ? sim.modeChoices.first : '',
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(11, 8, 11, 10),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: accent.withValues(alpha: 0.16),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              'CH ${sim.ncertChapter.toString().padLeft(2, '0')}',
                                              style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w900, color: accent),
                                            ),
                                          ),
                                          const Spacer(),
                                          Icon(
                                            sim.hasAnimation ? Icons.play_arrow_rounded : Icons.touch_app_rounded,
                                            size: 16,
                                            color: accent,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 5),
                                      Expanded(
                                        child: Text(
                                          sim.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(fontSize: 12.6, fontWeight: FontWeight.w800, height: 1.22),
                                        ),
                                      ),
                                      Text(
                                        sim.category,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 10, color: BioColors.textSecondaryDark, fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class MemoryTricksScreen extends StatefulWidget {
  const MemoryTricksScreen({super.key});

  @override
  State<MemoryTricksScreen> createState() => _MemoryTricksScreenState();
}

class _MemoryTricksScreenState extends State<MemoryTricksScreen> {
  BioSubject _subject = BioSubject.biology;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final items = memoryTricksItems
        .where((m) => m.subject == _subject)
        .where((m) =>
            q.isEmpty ||
            m.title.toLowerCase().contains(q) ||
            m.mnemonic.toLowerCase().contains(q) ||
            m.chapter.toLowerCase().contains(q))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Memory Tricks')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SubjectSelectorBar(
            selected: _subject,
            onChanged: (s) => setState(() => _subject = s),
          ),
          const SizedBox(height: 12),
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(
              hintText: 'Search mnemonics...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 14),
          ...items.map((m) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${m.chapter} · ${m.topic}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: _subject.color,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(m.title,
                            style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: _subject.color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            m.mnemonic,
                            style: TextStyle(
                              fontSize: 16.5,
                              fontWeight: FontWeight.w900,
                              color: _subject.color,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(m.explanation,
                            style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

class DefinitionsScreen extends StatefulWidget {
  const DefinitionsScreen({super.key});

  @override
  State<DefinitionsScreen> createState() => _DefinitionsScreenState();
}

class _DefinitionsScreenState extends State<DefinitionsScreen> {
  BioSubject _subject = BioSubject.biology;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final all = topicsForSubject(_subject)
        .expand((t) => t.definitions)
        .toList()
      ..sort((a, b) => a.term.toLowerCase().compareTo(b.term.toLowerCase()));
    final filtered = _query.trim().isEmpty
        ? all
        : all
            .where((d) =>
                d.term.toLowerCase().contains(_query.toLowerCase()) ||
                d.meaning.toLowerCase().contains(_query.toLowerCase()))
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Definitions A–Z')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SubjectSelectorBar(
            selected: _subject,
            onChanged: (s) => setState(() => _subject = s),
          ),
          const SizedBox(height: 12),
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(
              hintText: 'Search definitions...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 12),
          ...filtered.map((d) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: RichText(
                      text: TextSpan(
                        style: Theme.of(context).textTheme.bodyLarge,
                        children: [
                          TextSpan(
                            text: '${d.term}: ',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: _subject.color,
                            ),
                          ),
                          TextSpan(text: d.meaning),
                        ],
                      ),
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
