import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/exam_booster_data.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/bio_chem_diagrams.dart';
import '../widgets/bio_diagram.dart';
import '../widgets/subject_selector.dart';

/// Unified Class 12 PCB **Exam Booster** with a top `Biology | Chemistry | Physics`
/// selector so every single tab stays strictly separated by subject (zero mixing).
class ExamBoosterScreen extends StatefulWidget {
  final AppState appState;
  final BioSubject initialSubject;

  const ExamBoosterScreen({
    super.key,
    required this.appState,
    this.initialSubject = BioSubject.biology,
  });

  @override
  State<ExamBoosterScreen> createState() => _ExamBoosterScreenState();
}

class _ExamBoosterScreenState extends State<ExamBoosterScreen> {
  late BioSubject _subject;

  @override
  void initState() {
    super.initState();
    _subject = widget.initialSubject;
  }

  @override
  Widget build(BuildContext context) {
    final accent = _subject.color;
    final chapters = chaptersForSubject(_subject);
    final subjectTopics = topicsForSubject(_subject);
    final diagramTopics =
        subjectTopics.where((t) => t.diagram != null).toList(growable: false);
    final schematicWidgets = chapters
        .map((c) => chapterSchematicDiagram(c.id))
        .whereType<Widget>()
        .toList(growable: false);
    final defs = subjectTopics
        .expand((t) => t.definitions)
        .toList(growable: false);
    final diffs = importantDifferences
        .where((d) => d.subject == _subject)
        .toList(growable: false);
    final qas = examBoosterQAs
        .where((qa) => qa.subject == _subject)
        .toList(growable: false);

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Exam Booster'),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(104),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
                  child: SubjectSelectorBar(
                    selected: _subject,
                    onChanged: (s) => setState(() => _subject = s),
                  ),
                ),
                TabBar(
                  isScrollable: true,
                  labelColor: accent,
                  indicatorColor: accent,
                  tabs: const [
                    Tab(text: '1-Page Revision'),
                    Tab(text: 'Differences'),
                    Tab(text: 'Diagrams'),
                    Tab(text: 'Definitions'),
                    Tab(text: 'Practice Q&A'),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            // 1. One-page revision (strictly selected subject)
            ListView(
              key: ValueKey('eb_rev_${_subject.code}'),
              padding: const EdgeInsets.all(16),
              children: [
                if (_subject == BioSubject.biology) ...[
                  Text('Frequently Tested Concepts',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: frequentlyTestedConcepts
                            .map((c) => Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Icon(Icons.star_rounded,
                                          size: 16,
                                          color: BioColors.accentAmber),
                                      const SizedBox(width: 8),
                                      Expanded(child: Text(c)),
                                    ],
                                  ),
                                ))
                            .toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                ],
                ...chapters.map((ch) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ch ${ch.ncertNumber.toString().padLeft(2, '0')} · ${ch.title}',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(color: accent),
                              ),
                              const SizedBox(height: 10),
                              ...ch.onePageSummary.map((line) => Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('• ',
                                            style: TextStyle(
                                                fontWeight: FontWeight.w800,
                                                color: accent)),
                                        Expanded(child: Text(line)),
                                      ],
                                    ),
                                  )),
                            ],
                          ),
                        ),
                      ),
                    )),
              ],
            ),

            // 2. Important Differences tables (strictly selected subject)
            diffs.isEmpty
                ? _EmptyTab(label: 'No ${_subject.label} comparison tables yet.')
                : ListView(
                    key: ValueKey('eb_diff_${_subject.code}'),
                    padding: const EdgeInsets.all(16),
                    children: diffs
                        .map((diff) => Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: Card(
                                clipBehavior: Clip.antiAlias,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      color: accent.withValues(alpha: 0.12),
                                      padding: const EdgeInsets.all(12),
                                      child: Text(
                                        diff.title,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          color: accent,
                                        ),
                                      ),
                                    ),
                                    Table(
                                      border: TableBorder.symmetric(
                                        inside: BorderSide(
                                          color: Theme.of(context).dividerColor,
                                          width: 0.6,
                                        ),
                                      ),
                                      children: [
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(10),
                                              child: Text(diff.leftHeader,
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w800)),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(10),
                                              child: Text(diff.rightHeader,
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w800)),
                                            ),
                                          ],
                                        ),
                                        ...diff.rows.map((r) => TableRow(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  child: Text(r.$1,
                                                      style: const TextStyle(
                                                          fontSize: 13)),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  child: Text(r.$2,
                                                      style: const TextStyle(
                                                          fontSize: 13)),
                                                ),
                                              ],
                                            )),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ))
                        .toList(),
                  ),

            // 3. Diagrams Gallery (strictly selected subject)
            (schematicWidgets.isEmpty && diagramTopics.isEmpty)
                ? _EmptyTab(label: 'No ${_subject.label} diagrams yet.')
                : ListView(
                    key: ValueKey('eb_diag_${_subject.code}'),
                    padding: const EdgeInsets.all(16),
                    children: [
                      ...schematicWidgets.map((w) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: w,
                          )),
                      ...diagramTopics.map((t) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: BioDiagramCard(
                              type: t.diagram!,
                              caption: t.diagramCaption,
                            ),
                          )),
                    ],
                  ),

            // 4. Key Definitions (strictly selected subject)
            defs.isEmpty
                ? _EmptyTab(label: 'No ${_subject.label} definitions yet.')
                : ListView(
                    key: ValueKey('eb_def_${_subject.code}'),
                    padding: const EdgeInsets.all(16),
                    children: defs
                        .map((d) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: RichText(
                                    text: TextSpan(
                                      style:
                                          Theme.of(context).textTheme.bodyLarge,
                                      children: [
                                        TextSpan(
                                          text: '${d.term}: ',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w800,
                                            color: accent,
                                          ),
                                        ),
                                        TextSpan(text: d.meaning),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ))
                        .toList(),
                  ),

            // 5. Short & Long Answer Q&A (strictly selected subject)
            qas.isEmpty
                ? _EmptyTab(label: 'No ${_subject.label} practice Q&As yet.')
                : ListView(
                    key: ValueKey('eb_qa_${_subject.code}'),
                    padding: const EdgeInsets.all(16),
                    children: qas
                        .map((qa) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Card(
                                child: ExpansionTile(
                                  title: Text(
                                    qa.question,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.5),
                                  ),
                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Wrap(
                                      spacing: 6,
                                      children: [
                                        Chip(
                                          label: Text(qa.isLongAnswer
                                              ? 'Long Answer'
                                              : 'Short Answer'),
                                          visualDensity: VisualDensity.compact,
                                        ),
                                        Chip(
                                          label: Text(qa.tag),
                                          visualDensity: VisualDensity.compact,
                                        ),
                                      ],
                                    ),
                                  ),
                                  childrenPadding:
                                      const EdgeInsets.fromLTRB(16, 0, 16, 16),
                                  expandedAlignment: Alignment.centerLeft,
                                  children: [
                                    Text(qa.answer,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge),
                                  ],
                                ),
                              ),
                            ))
                        .toList(),
                  ),
          ],
        ),
      ),
    );
  }
}

class _EmptyTab extends StatelessWidget {
  final String label;
  const _EmptyTab({required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
