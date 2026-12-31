import 'package:material_ui/material_ui.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/bio_logo.dart';
import 'main_shell.dart';

class OnboardingScreen extends StatefulWidget {
  final AppState appState;

  const OnboardingScreen({super.key, required this.appState});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  final TextEditingController _nameController = TextEditingController();
  int _page = 0;
  int _goalMinutes = 20;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await widget.appState.completeOnboarding(
      name: _nameController.text,
      goalMinutes: _goalMinutes,
    );
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => MainShell(appState: widget.appState)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _finish,
                child: const Text('Skip'),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _page = i),
                children: [
                  _buildIntroPage(),
                  _buildFeaturesPage(),
                  _buildSetupPage(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: Row(
                children: [
                  Row(
                    children: List.generate(3, (i) {
                      final active = i == _page;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: const EdgeInsets.only(right: 6),
                        height: 8,
                        width: active ? 24 : 8,
                        decoration: BoxDecoration(
                          color: active
                              ? BioColors.primary
                              : BioColors.primary.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      );
                    }),
                  ),
                  const Spacer(),
                  FilledButton.icon(
                    onPressed: () {
                      if (_page < 2) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 280),
                          curve: Curves.easeOutCubic,
                        );
                      } else {
                        _finish();
                      }
                    },
                    icon: Icon(_page < 2
                        ? Icons.arrow_forward_rounded
                        : Icons.rocket_launch_rounded),
                    label: Text(_page < 2 ? 'Next' : 'Start Learning'),
                    style: FilledButton.styleFrom(
                      backgroundColor: BioColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 22, vertical: 13),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntroPage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const BioLogo(size: 100),
          const SizedBox(height: 28),
          Text(
            'Welcome to BioSprint',
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            'Understand Biology. Remember Faster.\nBuilt for NCERT Class 10 Science Biology — crisp Quick Notes, labelled diagrams, flashcards, and offline practice.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: const [
              Chip(
                avatar: Icon(Icons.school_rounded, size: 16, color: BioColors.primaryDark),
                label: Text('Class 10'),
              ),
              Chip(
                avatar: Icon(Icons.eco_rounded, size: 16, color: BioColors.primaryDark),
                label: Text('Biology'),
              ),
              Chip(
                avatar: Icon(Icons.offline_pin_rounded, size: 16, color: BioColors.primaryDark),
                label: Text('100% Offline'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesPage() {
    final items = [
      (
        Icons.menu_book_rounded,
        'Quick Notes + Diagrams',
        'Every topic is broken into crisp line-by-line notes with zoomable labelled diagrams and exam points.',
        BioColors.primary,
      ),
      (
        Icons.style_rounded,
        'Smart Flashcards',
        'Flip cards with spaced repetition, Daily 10-Card Challenge, and Difficult Cards collection.',
        BioColors.accentPurple,
      ),
      (
        Icons.quiz_rounded,
        'Topic Quizzes & Mock Tests',
        '4–5 questions right after every topic plus timed chapter & full-syllabus tests with explanations.',
        BioColors.accentBlue,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Everything you need\nto score higher',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 24),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: item.$4.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(item.$1, color: item.$4, size: 26),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.$2,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium),
                              const SizedBox(height: 4),
                              Text(item.$3,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(fontSize: 13)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildSetupPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          Text(
            'Personalise your\nstudy plan',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'You can always change these later in Profile.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 28),
          Text('Your Name', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          TextField(
            controller: _nameController,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              hintText: 'e.g. Aarav, Priya, Samad',
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              prefixIcon: const Icon(Icons.person_outline_rounded),
            ),
          ),
          const SizedBox(height: 24),
          Text('Daily Study Goal',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Row(
            children: [10, 20, 30, 45].map((mins) {
              final selected = _goalMinutes == mins;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text('${mins}m'),
                    selected: selected,
                    onSelected: (_) => setState(() => _goalMinutes = mins),
                    showCheckmark: false,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.check_circle_rounded,
                  color: BioColors.primary),
              title: const Text('Class 10 · Biology (NCERT)'),
              subtitle: const Text(
                'Chapters 5, 6, 7, 8 & 13 · Offline ready',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
