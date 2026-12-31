import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/exam_booster_data.dart';
import '../data/exam_tools_data.dart';
import '../models/bio_models.dart';
import '../theme/app_theme.dart';
import '../widgets/bio_diagram.dart';
import '../widgets/subject_selector.dart';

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

  @override
  Widget build(BuildContext context) {
    final topics = topicsForSubject(_subject)
        .where((t) => t.diagram != null)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Diagram Lab')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SubjectSelectorBar(
            selected: _subject,
            onChanged: (s) => setState(() => _subject = s),
          ),
          const SizedBox(height: 14),
          if (topics.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(_subject.icon, color: _subject.color, size: 36),
                    const SizedBox(height: 10),
                    Text(
                      'No verified ${_subject.label} NCERT vector diagrams imported yet.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Only verified syllabus diagrams are displayed here. Open Formula Bank for ${_subject.label} equations and concepts.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            )
          else
            ...topics.map((t) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: BioDiagramCard(
                    type: t.diagram!,
                    caption: t.diagramCaption,
                  ),
                )),
        ],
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

class PyqBankScreen extends StatefulWidget {
  const PyqBankScreen({super.key});

  @override
  State<PyqBankScreen> createState() => _PyqBankScreenState();
}

class _PyqBankScreenState extends State<PyqBankScreen> {
  BioSubject _subject = BioSubject.biology;
  String _query = '';
  Difficulty? _difficulty;

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final items = examBoosterQAs
        .where((qa) => qa.subject == _subject)
        .where((qa) => _difficulty == null || qa.difficulty == _difficulty)
        .where((qa) =>
            q.isEmpty ||
            qa.question.toLowerCase().contains(q) ||
            qa.chapterTitle.toLowerCase().contains(q) ||
            qa.concept.toLowerCase().contains(q))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('PYQ & Exam Bank')),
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
              hintText: 'Search questions, chapters, concepts...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: _difficulty == null,
                onSelected: (_) => setState(() => _difficulty = null),
              ),
              ChoiceChip(
                label: const Text('Easy'),
                selected: _difficulty == Difficulty.easy,
                onSelected: (_) => setState(() => _difficulty = Difficulty.easy),
              ),
              ChoiceChip(
                label: const Text('Medium'),
                selected: _difficulty == Difficulty.medium,
                onSelected: (_) =>
                    setState(() => _difficulty = Difficulty.medium),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: BioColors.surfaceElevatedDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: BioColors.borderDark),
            ),
            child: const Text(
              'Class 12 CBSE / NCERT only · Clearly labeled NCERT-based practice questions (no fabricated exam years).',
              style: TextStyle(fontSize: 12),
            ),
          ),
          const SizedBox(height: 12),
          ...items.map((qa) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ExpansionTile(
                    title: Text(
                      qa.question,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 14),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          Chip(
                            label: Text(qa.chapterTitle,
                                style: const TextStyle(fontSize: 10.5)),
                            visualDensity: VisualDensity.compact,
                          ),
                          Chip(
                            label: Text(
                              qa.difficulty == Difficulty.easy
                                  ? 'Easy'
                                  : 'Medium',
                              style: const TextStyle(fontSize: 10.5),
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                          Chip(
                            label: Text(qa.tag,
                                style: const TextStyle(fontSize: 10)),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                    ),
                    expandedAlignment: Alignment.centerLeft,
                    childrenPadding:
                        const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      Text(qa.answer,
                          style: Theme.of(context).textTheme.bodyLarge),
                      if (qa.concept.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          'NCERT Concept: ${qa.concept}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _subject.color,
                          ),
                        ),
                      ],
                      if (qa.examNote.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Exam Note: ${qa.examNote}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: BioColors.warning,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
