import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../data/biology_chapters.dart';
import '../models/bio_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class FlashcardsScreen extends StatelessWidget {
  final AppState appState;

  const FlashcardsScreen({super.key, required this.appState});

  void _openDeck(BuildContext context, String title, List<BioFlashcard> cards) {
    if (cards.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No flashcards available in this deck yet.')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _FlashcardPlayerScreen(
          title: title,
          cards: cards,
          appState: appState,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allCards = allBiologyFlashcards;
    final mastered = appState.masteredFlashcardCount;
    final difficultCards = allCards
        .where((c) => appState.flashcardProgress[c.id]?.needsRevision ?? false)
        .toList();
    final savedCards = allCards
        .where((c) => appState.savedFlashcardIds.contains(c.id))
        .toList();

    final dailyTen = List<BioFlashcard>.from(allCards)
      ..shuffle(math.Random(DateTime.now().day + DateTime.now().month * 31));
    final randomMix = List<BioFlashcard>.from(allCards)..shuffle();

    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          // Progress Summary
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Spaced Repetition Mastery',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '$mastered of ${allCards.length} cards mastered · ${difficultCards.length} need revision',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12.5),
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: allCards.isEmpty ? 0 : mastered / allCards.length,
                            minHeight: 7,
                            valueColor: const AlwaysStoppedAnimation<Color>(BioColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Smart Decks
          Row(
            children: [
              Expanded(
                child: _SmartDeckCard(
                  icon: Icons.bolt_rounded,
                  title: 'Daily 10',
                  subtitle: 'Today’s mix',
                  color: BioColors.primary,
                  onTap: () => _openDeck(
                    context,
                    'Daily 10-Card Challenge',
                    dailyTen.take(10).toList(),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SmartDeckCard(
                  icon: Icons.shuffle_rounded,
                  title: 'Random Mix',
                  subtitle: 'All ${allCards.length} cards',
                  color: BioColors.accentBlue,
                  onTap: () => _openDeck(context, 'Random Revision', randomMix),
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
                  title: 'Need Revision',
                  subtitle: '${difficultCards.length} difficult',
                  color: BioColors.accentAmber,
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
                  color: BioColors.accentPurple,
                  onTap: () => _openDeck(context, 'Saved Cards', savedCards),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Text(
            'Chapter-Wise Decks',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 17),
          ),
          const SizedBox(height: 10),
          ...allBiologyChapters.map((ch) {
            final cards = ch.allFlashcards;
            final chMastered = cards
                .where((c) => appState.flashcardProgress[c.id]?.isMastered ?? false)
                .length;
            final color = Color(ch.accentColorValue);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  leading: CircleAvatar(
                    backgroundColor: color.withValues(alpha: 0.14),
                    child: Text(
                      '${ch.ncertNumber}',
                      style: TextStyle(color: color, fontWeight: FontWeight.w800),
                    ),
                  ),
                  title: Text(ch.title,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${cards.length} cards · $chMastered mastered'),
                  trailing: const Icon(Icons.play_circle_fill_rounded,
                      color: BioColors.primary, size: 30),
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
        borderRadius: BorderRadius.circular(18),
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
                      fontWeight: FontWeight.w700, fontSize: 14)),
              Text(subtitle,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}

class _FlashcardPlayerScreen extends StatefulWidget {
  final String title;
  final List<BioFlashcard> cards;
  final AppState appState;

  const _FlashcardPlayerScreen({
    required this.title,
    required this.cards,
    required this.appState,
  });

  @override
  State<_FlashcardPlayerScreen> createState() => _FlashcardPlayerScreenState();
}

class _FlashcardPlayerScreenState extends State<_FlashcardPlayerScreen> {
  int _idx = 0;
  bool _showBack = false;
  int _knownCount = 0;
  int _reviseCount = 0;

  void _rate(bool knowIt) {
    final card = widget.cards[_idx];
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

  @override
  Widget build(BuildContext context) {
    final finished = _idx >= widget.cards.length;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: finished
            ? null
            : [
                IconButton(
                  tooltip: 'Bookmark flashcard',
                  onPressed: () {
                    widget.appState
                        .toggleFlashcardBookmark(widget.cards[_idx].id);
                    setState(() {});
                  },
                  icon: Icon(
                    widget.appState.savedFlashcardIds
                            .contains(widget.cards[_idx].id)
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: widget.appState.savedFlashcardIds
                            .contains(widget.cards[_idx].id)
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
                    Text('Deck Complete!',
                        style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 12),
                    Text(
                      'Know It: $_knownCount  ·  Need Revision: $_reviseCount',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: FilledButton.styleFrom(
                        backgroundColor: BioColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Back to Flashcards'),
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
                      Text(
                        'Card ${_idx + 1} of ${widget.cards.length}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const Spacer(),
                      Text(
                        _showBack ? 'ANSWER' : 'QUESTION',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: BioColors.primary,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: (_idx + 1) / widget.cards.length,
                      minHeight: 6,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          BioColors.primary),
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
                                  borderRadius: BorderRadius.circular(26),
                                  gradient: isBack
                                      ? const LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            BioColors.primary,
                                            BioColors.primaryDark,
                                          ],
                                        )
                                      : null,
                                  color: isBack
                                      ? null
                                      : Theme.of(context).cardTheme.color,
                                  border: Border.all(
                                    color: isBack
                                        ? Colors.transparent
                                        : BioColors.primary
                                            .withValues(alpha: 0.35),
                                    width: 1.8,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: BioColors.primary
                                          .withValues(alpha: 0.12),
                                      blurRadius: 18,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      isBack
                                          ? Icons.lightbulb_rounded
                                          : Icons.help_outline_rounded,
                                      size: 32,
                                      color: isBack
                                          ? Colors.white70
                                          : BioColors.primary,
                                    ),
                                    const SizedBox(height: 18),
                                    Text(
                                      isBack
                                          ? widget.cards[_idx].back
                                          : widget.cards[_idx].front,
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
                              color: BioColors.accentAmber),
                          label: const Text('Need Revision'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: BioColors.accentAmber),
                            foregroundColor: BioColors.accentAmber,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => _rate(true),
                          icon: const Icon(Icons.check_rounded),
                          label: const Text('Know It'),
                          style: FilledButton.styleFrom(
                            backgroundColor: BioColors.primary,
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
    );
  }
}
