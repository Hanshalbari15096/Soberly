import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../core/prefs.dart';

final privacyAcceptedProvider = StateProvider<bool>((ref) => false);

class PrivacyScreen extends ConsumerStatefulWidget {
  const PrivacyScreen({super.key});

  @override
  ConsumerState<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends ConsumerState<PrivacyScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _hasScrolledToBottom = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      if (_scrollController.position.maxScrollExtent <= 0 && !_hasScrolledToBottom) {
        setState(() => _hasScrolledToBottom = true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 50) {
      if (!_hasScrolledToBottom) {
        setState(() => _hasScrolledToBottom = true);
      }
    }
  }

  Future<void> _completeOnboarding() async {
    await ref.read(sharedPreferencesProvider).setBool(
      PrefKeys.onboardingCompleted,
      true,
    );
    if (mounted) context.go('/pledge');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final privacyAccepted = ref.watch(privacyAcceptedProvider);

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
                        context.canPop() ? context.pop() : context.go('/onboarding'),
                    variant: ClayButtonVariant.ghost,
                    size: ClayButtonSize.small,
                    padding: const EdgeInsets.all(8),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.privacyTitle,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 48), // Balance the back button
                ],
              ),
            ),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),

                    // Privacy illustration
                    Center(
                      child: ClayAvatar(
                        radius: 60,
                        backgroundColor: ClayTokens.successContainer,
                        child: Icon(
                          Icons.shield_rounded,
                          size: 48,
                          color: ClayTokens.success,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Main privacy statement
                    Text(
                      l10n.privacyBody,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                        height: 1.7,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Key privacy points
                    _PrivacyPoint(
                      icon: Icons.phone_android_rounded,
                      title: '100% Offline',
                      description: 'The app works without internet. No data leaves your device.',
                      color: ClayTokens.primary,
                    ),
                    _PrivacyPoint(
                      icon: Icons.no_accounts_rounded,
                      title: 'No Accounts',
                      description: 'No login, no email, no phone number required. Ever.',
                      color: ClayTokens.accent,
                    ),
                    _PrivacyPoint(
                      icon: Icons.analytics_outlined,
                      title: 'Zero Analytics',
                      description: 'No tracking, no crash reporting, no usage statistics.',
                      color: ClayTokens.success,
                    ),
                    _PrivacyPoint(
                      icon: Icons.delete_forever_rounded,
                      title: 'Delete Anytime',
                      description: 'One tap in Settings wipes all your data permanently.',
                      color: ClayTokens.sos,
                    ),

                    const SizedBox(height: 32),

                    // What we store locally
                    Text(
                      'What stays on your phone:',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _DataPoint(
                      'Sobriety streak & money saved',
                      Icons.monetization_on_rounded,
                    ),
                    _DataPoint(
                      'Craving logs, triggers, moods',
                      Icons.psychology_rounded,
                    ),
                    _DataPoint(
                      'WHO ASSIST/AUDIT answers',
                      Icons.assignment_rounded,
                    ),
                    _DataPoint(
                      'Chat with Mitr (AI companion)',
                      Icons.chat_rounded,
                    ),
                    _DataPoint(
                      'Pledge text & date',
                      Icons.description_rounded,
                    ),
                    _DataPoint(
                      'Language & notification preferences',
                      Icons.settings_rounded,
                    ),

                    const SizedBox(height: 32),

                    // Consent checkbox
                    Consumer(
                      builder: (context, ref, _) {
                        return ClayCard(
                          depth: ClayDepth.inset,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () {
                              ref.read(privacyAcceptedProvider.notifier).state =
                                  !privacyAccepted;
                            },
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Checkbox(
                                  value: privacyAccepted,
                                  onChanged: (value) {
                                    ref
                                        .read(privacyAcceptedProvider.notifier)
                                        .state = value ?? false;
                                  },
                                  activeColor: ClayTokens.primary,
                                  checkColor: ClayTokens.textOnPrimary,
                                  visualDensity: VisualDensity.compact,
                                  side: BorderSide(
                                    color: ClayTokens.clayDark
                                        .withValues(alpha: 0.5),
                                    width: 1.5,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      l10n.privacyAcknowledge,
                                      maxLines: 1,
                                      style: theme.textTheme.titleSmall
                                          ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 24),

                    // Scroll hint
                    if (!_hasScrolledToBottom)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 20,
                                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Scroll to read all',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Continue button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Consumer(
                builder: (context, ref, _) {
                  final canContinue = privacyAccepted && _hasScrolledToBottom;
                  return ClayButton(
                    onPressed: canContinue ? _completeOnboarding : null,
                    variant: ClayButtonVariant.primary,
                    size: ClayButtonSize.large,
                    isFullWidth: true,
                    child: Text(l10n.continueButton),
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

class _PrivacyPoint extends StatelessWidget {
  const _PrivacyPoint({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String description;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ClayCard(
        depth: ClayDepth.level1,
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(ClayTokens.radiusSmall),
              ),
              child: Icon(icon, size: 22, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                      height: 1.4,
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
}

class _DataPoint extends StatelessWidget {
  const _DataPoint(this.label, this.icon);

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}