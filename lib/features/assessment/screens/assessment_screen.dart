import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import 'package:drift/drift.dart' show Value;

import '../../../../core/data/data_loader.dart';
import '../../../../core/db/database.dart';
import '../../../../core/providers.dart';
import '../services/assist_scorer.dart';

class AssessmentScreen extends ConsumerStatefulWidget {
  const AssessmentScreen({super.key});

  @override
  ConsumerState<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends ConsumerState<AssessmentScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _advancing = false;
  Map<String, dynamic> _assist = {};
  List<dynamic> _questions = [];

  // answers map: questionId -> answer (0..3 or custom)
  final Map<int, int> _answers = {};

  static final DataLoader _loader = DataLoader();

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    final data = await _loader.loadObject(
      'assets/data/who_assist.json',
      fallback: {'questions': []},
    );
    if (mounted) {
      setState(() {
        _assist = data;
        _questions = (data['questions'] as List?) ?? [];
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _selectAnswer(int questionId, int value, int pageIndex) async {
    if (_advancing || _currentPage != pageIndex) return;
    setState(() {
      _answers[questionId] = value;
      _advancing = true;
    });
    // Brief visual beat so the user sees their chosen option highlight before
    // sliding to the next question (or submitting on the final one).
    await Future<void>.delayed(const Duration(milliseconds: 150));
    if (!mounted) return;
    try {
      await _next();
    } finally {
      if (mounted) {
        setState(() => _advancing = false);
      }
    }
  }

  Future<void> _next() async {
    if (_currentPage < _questions.length - 1) {
      await _pageController.nextPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    } else {
      await _submit();
    }
  }

  void _previous() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _submit() async {
    final bands = (_assist['scoring']?['bands'] as List?) ?? [];
    final result = AssistScorer.evaluate(answers: _answers, bands: bands);

    // Persist the latest assessment score locally in UserProfile.
    final db = ref.read(appDatabaseProvider);
    final existing = await db.select(db.userProfile).get();
    if (existing.isEmpty) {
      await db.into(db.userProfile).insert(
        UserProfileCompanion(
          assistAuditScore: Value(result.score),
          updatedAt: Value(DateTime.now()),
        ),
      );
    } else {
      await (db.update(db.userProfile)
            ..where((t) => t.id.equals(existing.first.id)))
          .write(
        UserProfileCompanion(
          assistAuditScore: Value(result.score),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }

    if (!mounted) return;
    context.go('/assessment/result', extra: {
      'score': result.score,
      'band': result.band,
      'answers': _answers,
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_questions.isEmpty) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(l10n.whoAssessTitle),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: ClayButton(
          icon: const Icon(Icons.arrow_back_rounded, size: 20),
          semanticLabel: l10n.backLabel,
          onPressed: () => context.pop(),
          variant: ClayButtonVariant.ghost,
          size: ClayButtonSize.small,
          padding: const EdgeInsets.all(8),
          child: const SizedBox.shrink(),
        ),
        title: Text(l10n.whoAssessTitle),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ClayButton(
              onPressed: () => context.push('/sos'),
              variant: ClayButtonVariant.sos,
              size: ClayButtonSize.small,
              child: Text(l10n.sosShort),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: LinearProgressIndicator(
                value: (_currentPage + 1) / _questions.length,
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                valueColor: AlwaysStoppedAnimation(
                    Theme.of(context).colorScheme.primary),
                minHeight: 6,
              ),
            ),

            // Question
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _questions.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final q = _questions[index] as Map<String, dynamic>;
                  return _QuestionPage(
                    index: index,
                    total: _questions.length,
                    question: q,
                    currentAnswer: _answers[q['id']],
                    onAnswer: (v) =>
                        _selectAnswer(q['id'] as int, v, index),
                    onPrevious: index > 0 ? _previous : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuestionPage extends StatelessWidget {
  const _QuestionPage({
    required this.index,
    required this.total,
    required this.question,
    required this.currentAnswer,
    required this.onAnswer,
    this.onPrevious,
  });

  final int index;
  final int total;
  final Map<String, dynamic> question;
  final int? currentAnswer;
  final ValueChanged<int> onAnswer;
  final VoidCallback? onPrevious;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final qText = (l10n.localeName == 'hi'
        ? question['text_hi']
        : question['text_en']) as String? ??
        question['text_en'] as String? ??
        'Question';

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: (constraints.maxHeight - 40).clamp(0, double.infinity),
          ),
          child: IntrinsicHeight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.questionOf(index + 1, total),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  qText,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                const SizedBox(height: 16),
                // 4-point scale (demo ASSIST uses 0..3 per item)
                _ScaleOptions(
                  currentAnswer: currentAnswer,
                  onAnswer: onAnswer,
                  l10n: l10n,
                  theme: theme,
                ),
                if (onPrevious != null) ...[
                  const SizedBox(height: 20),
                  ClayButton(
                    onPressed: onPrevious,
                    variant: ClayButtonVariant.outline,
                    size: ClayButtonSize.large,
                    isFullWidth: true,
                    child: Text(l10n.previousLabel),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ScaleOptions extends StatelessWidget {
  const _ScaleOptions({
    required this.currentAnswer,
    required this.onAnswer,
    required this.l10n,
    required this.theme,
  });

  final int? currentAnswer;
  final ValueChanged<int> onAnswer;
  final AppLocalizations l10n;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final List<Widget> items = [];
    for (int i = 0; i <= 3; i++) {
      final selected = currentAnswer == i;
      items.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Semantics(
            button: true,
            selected: selected,
            label: _scaleLabel(i, l10n.localeName),
            child: InkWell(
              onTap: () => onAnswer(i),
              borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
              child: AnimatedContainer(
                duration: reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 150),
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
                  border: Border.all(
                    color: selected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outline.withValues(alpha: 0.35),
                    width: selected ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      selected
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: selected
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _scaleLabel(i, l10n.localeName),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: selected
                              ? theme.colorScheme.onPrimary
                              : theme.colorScheme.onSurface,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }
    return Column(children: items);
  }

  String _scaleLabel(int i, String locale) {
    if (locale == 'hi') {
      return switch (i) {
        0 => 'कभी नहीं',
        1 => 'कभी-कभी',
        2 => 'अक्सर',
        _ => 'लगभग रोज',
      };
    }
    return switch (i) {
      0 => 'Never',
      1 => 'Sometimes',
      2 => 'Often',
      _ => 'Almost daily',
    };
  }
}
