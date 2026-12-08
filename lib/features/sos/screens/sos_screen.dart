import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';

import '../../../../shared/emergency_contacts.dart';

class SosScreen extends ConsumerWidget {
  const SosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final contacts = ref.watch(emergencyContactsProvider);

    Future<void> dial(String number) async {
      final uri = Uri.parse('tel:$number');
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.dialFallback(number))),
        );
      }
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    ClayButton(
                      icon: const Icon(Icons.close_rounded, size: 20),
                      semanticLabel: l10n.closeLabel,
                      onPressed: () => context.pop(),
                      variant: ClayButtonVariant.ghost,
                      size: ClayButtonSize.small,
                      padding: const EdgeInsets.all(8),
                      child: const SizedBox.shrink(),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.sosEmergencyTitle,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.error,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),

              const SizedBox(height: 8),
              Center(
                child: Text(
                  l10n.sosReassurance,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),

              // National helplines
              ClayCard(
                depth: ClayDepth.level2,
                padding: const EdgeInsets.all(20),
                color: theme.colorScheme.errorContainer,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.error.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(ClayTokens.radiusSmall),
                          ),
                          child: Icon(
                            Icons.phone_in_talk_rounded,
                            color: theme.colorScheme.error,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '1800-11-0031',
                                style: theme.textTheme.displaySmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: theme.colorScheme.error,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              Text(
                                l10n.sosMosje,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: theme.colorScheme.onErrorContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClayButton(
                      icon: const Icon(Icons.call_rounded, size: 18),
                      onPressed: () => dial('1800-11-0031'),
                      variant: ClayButtonVariant.sos,
                      isFullWidth: true,
                      child: Text(l10n.sosCallNow),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              ClayCard(
                depth: ClayDepth.level2,
                padding: const EdgeInsets.all(20),
                color: theme.colorScheme.errorContainer,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.error.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(ClayTokens.radiusSmall),
                          ),
                          child: Icon(
                            Icons.headset_mic_rounded,
                            color: theme.colorScheme.error,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '14416',
                                style: theme.textTheme.displaySmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: theme.colorScheme.error,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              Text(
                                l10n.sosTeleManas,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: theme.colorScheme.onErrorContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClayButton(
                      icon: const Icon(Icons.call_rounded, size: 18),
                      onPressed: () => dial('14416'),
                      variant: ClayButtonVariant.sos,
                      isFullWidth: true,
                      child: Text(l10n.sosCallNow),
                    ),
                  ],
                ),
              ),

              // Emergency contacts
              if (contacts.isNotEmpty) ...[
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.sosEmergencyContactsTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_rounded, size: 22),
                      tooltip: l10n.settingsAddContact,
                      color: theme.colorScheme.primary,
                      onPressed: () => showAddEmergencyContactDialog(context, ref),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...contacts.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ClayCard(
                      depth: ClayDepth.level1,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          ClayAvatar(
                            radius: 20,
                            backgroundColor: theme.colorScheme.primaryContainer,
                            child: Text(
                              c.name.isNotEmpty
                                  ? c.name[0].toUpperCase()
                                  : '?',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  c.name,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                if (c.relation.isNotEmpty)
                                  Text(
                                    c.relation,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color:
                                          theme.colorScheme.onSurface
                                              .withValues(alpha: 0.6),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          ClayButton(
                            icon: const Icon(Icons.call_rounded, size: 16),
                            semanticLabel: '${l10n.sosCallNow} ${c.name}',
                            onPressed: () => dial(c.phone),
                            variant: ClayButtonVariant.outline,
                            size: ClayButtonSize.small,
                            child: const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ] else ...[
                const SizedBox(height: 24),
                Center(
                  child: Column(
                    children: [
                      Text(
                        l10n.sosAddTrustedHint,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ClayButton(
                        icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
                        onPressed: () => showAddEmergencyContactDialog(context, ref),
                        variant: ClayButtonVariant.outline,
                        size: ClayButtonSize.small,
                        child: Text(l10n.sosAddContactButton),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 32),
              // Reassurance footer
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    l10n.sosStrengthFooter,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
