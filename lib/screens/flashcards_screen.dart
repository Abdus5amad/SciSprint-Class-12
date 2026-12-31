import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_selector.dart';

class FlashcardsScreen extends StatefulWidget {
  final AppState appState;

  const FlashcardsScreen({super.key, required this.appState});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  void _openDeck(BuildContext context, String title, List<BioFlashcard> cards) {
    if (cards.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No flashcards in this deck yet.')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FlashcardPlayerScreen(
          title: title,
          cards: cards,
          appState: widget.appState,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subject = widget.appState.activeSubject;
    final subjectCards = flashcardsForSubject(subject);
    final allCards = allBiologyFlashcards;
    final mastered = widget.appState.masteredFlashcardCount;
    final difficultCards = allCards
        .where((c) => widget.appState.flashcardProgress[c.id]?.needsRevision ?? false)
        .toList();
    final savedCards = allCards
        .where((c) => widget.appState.savedFlashcardIds.contains(c.id))
        .toList();
    final chapters = chaptersForSubject(subject);

    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.auto_graph_rounded,
                          color: BioColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Spaced Repetition Mastery',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$mastered of ${allCards.length} total cards mastered · ${difficultCards.length} difficult',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontSize: 12.5),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: allCards.isEmpty ? 0 : mastered / allCards.length,
                      minHeight: 7,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          BioColors.primary),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          SubjectSelectorBar(
            selected: subject,
            onChanged: (s) {
              widget.appState.setActiveSubject(s);
              setState(() {});
            },
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _SmartDeckCard(
                  icon: Icons.bolt_rounded,
                  title: 'Revision Mix',
                  subtitle: '${subjectCards.length} ${subject.shortLabel} cards',
                  color: subject.color,
                  onTap: () {
                    final mix = List<BioFlashcard>.from(subjectCards)..shuffle();
                    _openDeck(context, '${subject.label} Revision', mix);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SmartDeckCard(
                  icon: Icons.shuffle_rounded,
                  title: 'All PCB Mix',
                  subtitle: '${allCards.length} cards',
                  color: BioColors.secondary,
                  onTap: () {
                    final mix = List<BioFlashcard>.from(allCards)..shuffle();
                    _openDeck(context, 'All PCB Revision', mix);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _SmartDeckCard(
                  icon: Icons.warning_amber_rounded,
                  title: 'Difficult Cards',
                  subtitle: '${difficultCards.length} need review',
                  color: BioColors.warning,
                  onTap: () =>
                      _openDeck(context, 'Difficult Cards', difficultCards),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SmartDeckCard(
                  icon: Icons.bookmark_rounded,
                  title: 'Saved Cards',
                  subtitle: '${savedCards.length} bookmarked',
                  color: BioColors.chemistry,
                  onTap: () => _openDeck(context, 'Saved Cards', savedCards),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Text(
            '${subject.label} Chapter Decks',
            style:
                Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 17),
          ),
          const SizedBox(height: 10),
          ...chapters.map((ch) {
            final cards = ch.allFlashcards;
            final chMastered = cards
                .where((c) =>
                    widget.appState.flashcardProgress[c.id]?.isMastered ?? false)
                .length;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: subject.color.withValues(alpha: 0.14),
                    child: Text(
                      '${ch.ncertNumber}',
                      style: TextStyle(
                        color: subject.color,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  title: Text(ch.title,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${cards.length} cards · $chMastered mastered'),
                  trailing: Icon(Icons.play_circle_fill_rounded,
                      color: subject.color, size: 30),
                  onTap: () => _openDeck(context, ch.title, cards),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _SmartDeckCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _SmartDeckCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 10),
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, fontSize: 13.5)),
              Text(subtitle,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontSize: 11.8)),
            ],
          ),
        ),
      ),
    );
  }
}

class FlashcardPlayerScreen extends StatefulWidget {
  final String title;
  final List<BioFlashcard> cards;
  final AppState appState;

  const FlashcardPlayerScreen({
    super.key,
    required this.title,
    required this.cards,
    required this.appState,
  });

  @override
  State<FlashcardPlayerScreen> createState() => _FlashcardPlayerScreenState();
}

class _FlashcardPlayerScreenState extends State<FlashcardPlayerScreen> {
  late List<BioFlashcard> _deck;
  int _idx = 0;
  bool _showBack = false;
  int _knownCount = 0;
  int _reviseCount = 0;

  @override
  void initState() {
    super.initState();
    _deck = List<BioFlashcard>.from(widget.cards);
  }

  void _rate(bool knowIt) {
    final card = _deck[_idx];
    widget.appState.reviewFlashcard(cardId: card.id, knowIt: knowIt);
    setState(() {
      if (knowIt) {
        _knownCount++;
      } else {
        _reviseCount++;
      }
      _idx++;
      _showBack = false;
    });
  }

  void _shuffle() {
    setState(() {
      _deck.shuffle();
      _idx = 0;
      _showBack = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Deck shuffled!')),
    );
  }

  Future<bool> _confirmExit() async {
    if (_idx >= _deck.length || (_knownCount == 0 && _reviseCount == 0)) {
      return true;
    }
    final res = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Exit Flashcards?'),
        content: Text(
          'Your reviewed cards ($_knownCount Know, $_reviseCount Don’t Know) are already saved.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Stay'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Exit'),
          ),
        ],
      ),
    );
    return res ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final finished = _idx >= _deck.length;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await _confirmExit();
        if (leave && context.mounted) Navigator.of(context).pop();
      },
      child: Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: finished
            ? null
            : [
                IconButton(
                  tooltip: 'Shuffle deck',
                  onPressed: _shuffle,
                  icon: const Icon(Icons.shuffle_rounded),
                ),
                IconButton(
                  tooltip: 'Previous card',
                  onPressed: _idx == 0
                      ? null
                      : () => setState(() {
                            _idx--;
                            _showBack = false;
                          }),
                  icon: const Icon(Icons.chevron_left_rounded),
                ),
                IconButton(
                  tooltip: 'Next card',
                  onPressed: _idx + 1 >= _deck.length
                      ? null
                      : () => setState(() {
                            _idx++;
                            _showBack = false;
                          }),
                  icon: const Icon(Icons.chevron_right_rounded),
                ),
                IconButton(
                  tooltip: 'Save flashcard',
                  onPressed: () {
                    widget.appState
                        .toggleFlashcardBookmark(_deck[_idx].id);
                    setState(() {});
                  },
                  icon: Icon(
                    widget.appState.savedFlashcardIds
                            .contains(_deck[_idx].id)
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: widget.appState.savedFlashcardIds
                            .contains(_deck[_idx].id)
                        ? BioColors.primary
                        : null,
                  ),
                ),
              ],
      ),
      body: finished
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.celebration_rounded,
                        size: 64, color: BioColors.primary),
                    const SizedBox(height: 16),
                    Text('Session Complete!',
                        style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 10),
                    Text('Know: $_knownCount  ·  Don’t Know: $_reviseCount',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: FilledButton.styleFrom(
                        backgroundColor: BioColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Back to Cards'),
                    ),
                  ],
                ),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text('Card ${_idx + 1} / ${_deck.length}',
                          style: const TextStyle(fontWeight: FontWeight.w800)),
                      const Spacer(),
                      Chip(
                        backgroundColor: _deck[_idx].subject.color
                            .withValues(alpha: 0.14),
                        labelStyle: TextStyle(
                          color: _deck[_idx].subject.color,
                          fontWeight: FontWeight.w800,
                          fontSize: 11,
                        ),
                        label: Text(_deck[_idx].subject.label),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: (_idx + 1) / _deck.length,
                      minHeight: 6,
                      valueColor: AlwaysStoppedAnimation<Color>(
                          _deck[_idx].subject.color),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _showBack = !_showBack),
                      child: TweenAnimationBuilder<double>(
                        duration: const Duration(milliseconds: 360),
                        curve: Curves.easeInOutCubic,
                        tween: Tween<double>(end: _showBack ? math.pi : 0),
                        builder: (context, angle, _) {
                          final isBack = angle > math.pi / 2;
                          final accent = _deck[_idx].subject.color;
                          return Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.identity()
                              ..setEntry(3, 2, 0.0012)
                              ..rotateY(angle),
                            child: Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()
                                ..rotateY(isBack ? math.pi : 0),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(28),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(28),
                                  gradient: isBack
                                      ? LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            accent,
                                            BioColors.secondary,
                                          ],
                                        )
                                      : null,
                                  color: isBack
                                      ? null
                                      : Theme.of(context).cardTheme.color,
                                  border: Border.all(
                                    color: isBack
                                        ? Colors.transparent
                                        : accent.withValues(alpha: 0.4),
                                    width: 1.8,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: accent.withValues(alpha: 0.14),
                                      blurRadius: 18,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      isBack ? 'ANSWER' : 'QUESTION',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.0,
                                        color: isBack ? Colors.white70 : accent,
                                      ),
                                    ),
                                    const SizedBox(height: 18),
                                    Text(
                                      isBack
                                          ? _deck[_idx].back
                                          : _deck[_idx].front,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 20,
                                        height: 1.4,
                                        fontWeight: FontWeight.w700,
                                        color: isBack ? Colors.white : null,
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    Text(
                                      'Tap card to flip',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isBack
                                            ? Colors.white70
                                            : Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.color,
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
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _rate(false),
                          icon: const Icon(Icons.replay_rounded,
                              color: BioColors.warning),
                          label: const Text('Don’t Know'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: BioColors.warning),
                            foregroundColor: BioColors.warning,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => _rate(true),
                          icon: const Icon(Icons.check_rounded),
                          label: const Text('Know'),
                          style: FilledButton.styleFrom(
                            backgroundColor: BioColors.success,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
      ),
    );
  }
}
