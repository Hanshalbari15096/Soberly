import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../core/prefs.dart';
import '../../action_plan/providers/action_plan_providers.dart';
import '../../trackers/providers/tracker_providers.dart';

final pledgeTextProvider = StateProvider<String>((ref) => '');
final pledgeDateProvider = StateProvider<DateTime>((ref) => DateTime.now());

class PledgeScreen extends ConsumerStatefulWidget {
  const PledgeScreen({super.key});

  @override
  ConsumerState<PledgeScreen> createState() => _PledgeScreenState();
}

class _PledgeScreenState extends ConsumerState<PledgeScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  final List<String> _suggestedPledges = [
    'I pledge to live a drug-free life, one day at a time.',
    'I commit to my recovery journey and will seek help when I need it.',
    'I promise to take care of my body and mind, staying free from substances.',
    'I choose health, clarity, and freedom over addiction.',
    'हर दिन मैं नशामुक्त रहूंगा। यह मेरा संकल्प है।',
  ];

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      ref.read(pledgeTextProvider.notifier).state = _controller.text;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _savePledgeAndNavigate() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    final now = DateTime.now();
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(PrefKeys.pledgeText, text);
    await prefs.setString(PrefKeys.pledgeDate, now.toIso8601String());
    await prefs.setBool(PrefKeys.pledgeTaken, true);

    await ref.read(actionPlanControllerProvider).addPledgeWithMilestone(text);
    ref.invalidate(actionPlanItemsProvider);
    ref.invalidate(quitDateProvider);
    ref.invalidate(recoveryStatsProvider);

    if (mounted) {
      context.go('/certificate', extra: text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final pledgeText = ref.watch(pledgeTextProvider);
    final canSave = pledgeText.trim().isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Row(
                children: [
                  ClayButton(
                    icon: const Icon(Icons.arrow_back_rounded, size: 20),
                    semanticLabel: l10n.backLabel,
                    onPressed: () =>
                        context.canPop() ? context.pop() : context.go('/privacy'),
                    variant: ClayButtonVariant.ghost,
                    size: ClayButtonSize.small,
                    padding: const EdgeInsets.all(8),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.pledgeTitle,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            // Subtitle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                l10n.pledgeSubtitle,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 24),

            // Suggested pledges
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Your pledge section
                    Text(
                      'Your Pledge',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ClayTextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      maxLines: 5,
                      minLines: 4,
                      hint: 'Write your personal commitment...',
                      textInputAction: TextInputAction.newline,
                    ),

                    const SizedBox(height: 24),

                    // Suggested pledges
                    Text(
                      'Or choose one:',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ..._suggestedPledges.map((pledge) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ClayCard(
                            depth: ClayDepth.level1,
                            onTap: () {
                              _controller.text = pledge;
                              _focusNode.unfocus();
                            },
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    pledge,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 16,
                                  color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                                ),
                              ],
                            ),
                          ),
                        )),
                  ],
                ),
              ),
            ),

            // Date display
            Consumer(
              builder: (context, ref, _) {
                final date = ref.watch(pledgeDateProvider);
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: ClayCard(
                    depth: ClayDepth.inset,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 18,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Pledge Date: ${DateFormat('dd MMM yyyy', l10n.localeName).format(date)}',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Save button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: ClayButton(
                onPressed: canSave ? _savePledgeAndNavigate : null,
                variant: ClayButtonVariant.primary,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(l10n.takePledge),
              ),
            ),
          ],
        ),
      ),
    );
  }
}