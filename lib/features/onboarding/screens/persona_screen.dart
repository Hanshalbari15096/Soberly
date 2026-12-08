import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'dart:async';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../core/prefs.dart';

enum Persona { recovery, awareness, supporter }

final selectedPersonaProvider = StateProvider<Persona?>((ref) {
  final saved = ref.read(sharedPreferencesProvider).getString(PrefKeys.persona);
  if (saved == null) return null;
  for (final p in Persona.values) {
    if (p.name == saved) return p;
  }
  return null;
});

class PersonaScreen extends ConsumerWidget {
  const PersonaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final selectedPersona = ref.watch(selectedPersonaProvider);

    final personas = [
      _PersonaData(
        persona: Persona.recovery,
        title: l10n.personaRecovery,
        subtitle: l10n.personaRecoverySub,
        icon: Icons.self_improvement_rounded,
        color: ClayTokens.primary,
        illustrationAsset: 'assets/images/illustration_recovery.svg',
      ),
      _PersonaData(
        persona: Persona.awareness,
        title: l10n.personaAwareness,
        subtitle: l10n.personaAwarenessSub,
        icon: Icons.school_rounded,
        color: ClayTokens.accent,
        illustrationAsset: 'assets/images/illustration_awareness.svg',
      ),
      _PersonaData(
        persona: Persona.supporter,
        title: l10n.personaSupporter,
        subtitle: l10n.personaSupporterSub,
        icon: Icons.favorite_rounded,
        color: ClayTokens.success,
        illustrationAsset: 'assets/images/illustration_supporter.svg',
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),

              // Header
              Column(
                children: [
                  Text(
                    l10n.personaTitle,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This personalizes your home screen — all features stay available.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Persona cards
              Expanded(
                child: ListView.separated(
                  itemCount: personas.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final data = personas[index];
                    final isSelected = selectedPersona == data.persona;

                    return ClayCard(
                      depth: isSelected ? ClayDepth.level2 : ClayDepth.level1,
                      onTap: () {
                        ref.read(selectedPersonaProvider.notifier).state = data.persona;
                        unawaited(
                          ref.read(sharedPreferencesProvider).setString(
                            PrefKeys.persona,
                            data.persona.name,
                          ),
                        );
                      },
                      padding: const EdgeInsets.all(20),
                      color: isSelected ? data.color.withValues(alpha: 0.1) : null,
                      child: Row(
                        children: [
                          // Icon circle
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: isSelected ? data.color : data.color.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
                            ),
                            child: Icon(
                              data.icon,
                              size: 28,
                              color: isSelected ? ClayTokens.textOnPrimary : data.color,
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Text content
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data.title,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: isSelected ? data.color : theme.colorScheme.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  data.subtitle,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Selection indicator
                          AnimatedContainer(
                            duration: (MediaQuery.maybeDisableAnimationsOf(
                                        context) ??
                                    false)
                                ? Duration.zero
                                : const Duration(milliseconds: 200),
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: isSelected ? data.color : Colors.transparent,
                              border: Border.all(
                                color: isSelected ? data.color : ClayTokens.clayDark.withValues(alpha: 0.3),
                                width: 2,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: isSelected
                                ? const Icon(
                                    Icons.check,
                                    size: 18,
                                    color: ClayTokens.textOnPrimary,
                                  )
                                : null,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Continue button
              ClayButton(
                onPressed: selectedPersona == null
                    ? null
                    : () => context.go('/onboarding'),
                variant: ClayButtonVariant.primary,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(l10n.continueButton),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _PersonaData {
  const _PersonaData({
    required this.persona,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.illustrationAsset,
  });

  final Persona persona;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String illustrationAsset;
}