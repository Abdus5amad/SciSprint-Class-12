import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../data/exam_booster_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/bio_diagram.dart';

class ExamBoosterScreen extends StatelessWidget {
  final AppState appState;

  const ExamBoosterScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final diagramTopics =
        allBiologyTopics.where((t) => t.diagram != null).toList();
    final allDefs = allBiologyTopics
        .expand((t) => t.definitions)
        .toList(growable: false);

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Exam Booster'),
          bottom: const TabBar(
            isScrollable: true,
            labelColor: BioColors.primary,
            indicatorColor: BioColors.primary,
            tabs: [
              Tab(text: '1-Page Revision'),
              Tab(text: 'Differences'),
              Tab(text: 'Diagrams'),
              Tab(text: 'Definitions'),
              Tab(text: 'Practice Q&A'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // 1. One-page revision + Frequently tested
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.star_rounded,
                                        size: 16, color: BioColors.accentAmber),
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
                ...allBiologyChapters.map((ch) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ch ${ch.ncertNumber} · ${ch.title}',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(color: Color(ch.accentColorValue)),
                              ),
                              const SizedBox(height: 10),
                              ...ch.onePageSummary.map((line) => Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text('• ',
                                            style: TextStyle(
                                                fontWeight: FontWeight.w800)),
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

            // 2. Important Differences tables
            ListView(
              padding: const EdgeInsets.all(16),
              children: importantDifferences
                  .map((diff) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: double.infinity,
                                color: BioColors.primary.withValues(alpha: 0.12),
                                padding: const EdgeInsets.all(12),
                                child: Text(
                                  diff.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    color: BioColors.primary,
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
                                                fontWeight: FontWeight.w800)),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(10),
                                        child: Text(diff.rightHeader,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w800)),
                                      ),
                                    ],
                                  ),
                                  ...diff.rows.map((r) => TableRow(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(10),
                                            child: Text(r.$1,
                                                style: const TextStyle(
                                                    fontSize: 13)),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(10),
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

            // 3. Diagrams Gallery
            ListView(
              padding: const EdgeInsets.all(16),
              children: diagramTopics
                  .map((t) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: BioDiagramCard(
                          type: t.diagram!,
                          caption: t.diagramCaption,
                        ),
                      ))
                  .toList(),
            ),

            // 4. Key Definitions
            ListView(
              padding: const EdgeInsets.all(16),
              children: allDefs
                  .map((d) => Padding(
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
                      ))
                  .toList(),
            ),

            // 5. Short & Long Answer Q&A
            ListView(
              padding: const EdgeInsets.all(16),
              children: examBoosterQAs
                  .map((qa) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Card(
                          child: ExpansionTile(
                            title: Text(
                              qa.question,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 14.5),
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
                                  style: Theme.of(context).textTheme.bodyLarge),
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
