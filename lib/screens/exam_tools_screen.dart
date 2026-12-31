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

  @override
  Widget build(BuildContext context) {
    final items = formulaBankItems.where((f) => f.subject == _subject).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Formula Bank')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SubjectSelectorBar(
            selected: _subject,
            onChanged: (s) => setState(() => _subject = s),
          ),
          const SizedBox(height: 14),
          ...items.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(f.title,
                            style: TextStyle(
                                color: _subject.color,
                                fontWeight: FontWeight.w800,
                                fontSize: 13.5)),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: BioColors.surfaceElevatedDark,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: BioColors.borderDark),
                          ),
                          child: Text(
                            f.formula,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(f.note,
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

class DiagramLabScreen extends StatelessWidget {
  const DiagramLabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topics = allBiologyTopics.where((t) => t.diagram != null).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Diagram Lab')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: topics.length,
        itemBuilder: (_, i) {
          final t = topics[i];
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: BioDiagramCard(type: t.diagram!, caption: t.diagramCaption),
          );
        },
      ),
    );
  }
}

class MemoryTricksScreen extends StatelessWidget {
  const MemoryTricksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Memory Tricks')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: memoryTricksItems
            .map((m) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Chip(
                                backgroundColor:
                                    m.subject.color.withValues(alpha: 0.16),
                                labelStyle: TextStyle(
                                    color: m.subject.color,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 11),
                                label: Text(m.subject.label),
                                visualDensity: VisualDensity.compact,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(m.title,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            m.mnemonic,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              color: m.subject.color,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(m.explanation,
                              style: Theme.of(context).textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ),
                ))
            .toList(),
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
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final all = allBiologyTopics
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
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: BioColors.primary,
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

class PyqBankScreen extends StatelessWidget {
  const PyqBankScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PYQ & Exam Bank')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Board-style practice questions curated from NCERT Class 10 & 12 concepts. Answers expand with clear explanations.',
                style: TextStyle(fontSize: 12.5),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...examBoosterQAs.map((qa) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ExpansionTile(
                    title: Text(qa.question,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14)),
                    subtitle: Text('${qa.chapterTitle} · ${qa.tag}',
                        style: const TextStyle(fontSize: 11.5)),
                    expandedAlignment: Alignment.centerLeft,
                    childrenPadding:
                        const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [Text(qa.answer)],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
