import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../shared/emergency_contacts.dart';
import '../models/crisis.dart';

class CrisisModal extends ConsumerWidget {
  const CrisisModal({
    super.key,
    required this.event,
    required this.onDismiss,
    this.onFindSupport,
  });

  final CrisisEvent event;
  final VoidCallback onDismiss;

  /// Hides the modal and opens the centre locator. Supplied by the chat screen
  /// so the underlying crisis event (and its inline card) survives the detour;
  /// when absent the modal dismisses itself and navigates.
  final VoidCallback? onFindSupport;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final contacts = ref.watch(emergencyContactsProvider);

    return Material(
      color: Colors.black.withValues(alpha: 0.6),
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ClayCard(
              depth: ClayDepth.level2,
              padding: const EdgeInsets.all(24),
              color: theme.colorScheme.errorContainer,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Crisis icon
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.error.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.warning_amber_rounded,
                      size: 40,
                      color: theme.colorScheme.error,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Title
                  Text(
                    l10n.crisisModalTitle,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.error,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    l10n.crisisModalBody,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onErrorContainer,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 24),

                  // Helpline buttons
                  _HelplineButton(
                    icon: Icons.phone_rounded,
                    label: l10n.sosMosje,
                    number: '1800-11-0031',
                    subtitle: l10n.sosMosje,
                    color: theme.colorScheme.error,
                    onTap: () => _dial(context, '1800-11-0031'),
                  ),

                  const SizedBox(height: 12),

                  _HelplineButton(
                    icon: Icons.headset_mic_rounded,
                    label: l10n.sosTeleManas,
                    number: '14416',
                    subtitle: l10n.sosTeleManas,
                    color: theme.colorScheme.primary,
                    onTap: () => _dial(context, '14416'),
                  ),

                  const SizedBox(height: 12),

                  _HelplineButton(
                    icon: Icons.emergency_rounded,
                    label: l10n.nationalEmergency,
                    number: '112',
                    subtitle: l10n.nationalEmergencySub,
                    color: theme.colorScheme.error,
                    onTap: () => _dial(context, '112'),
                  ),

                  const SizedBox(height: 24),

                  // Emergency contacts
                  ClayCard(
                    depth: ClayDepth.inset,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.contact_phone_rounded,
                              color: theme.colorScheme.primary,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.sosEmergencyContactsTitle,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (contacts.isEmpty)
                          Text(
                            l10n.crisisAddContactHint,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          )
                        else
                          ...contacts.map(
                            (c) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${c.name} (${c.phone})',
                                      style:
                                          theme.textTheme.bodyMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  ClayButton(
                                    icon: const Icon(Icons.call_rounded,
                                        size: 16),
                                    onPressed: () => _dial(context, c.phone),
                                    variant: ClayButtonVariant.sos,
                                    size: ClayButtonSize.small,
                                    child: Text(l10n.sosCallNow),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        const SizedBox(height: 12),
                        ClayButton(
                          icon: const Icon(Icons.add_rounded, size: 18),
                          onPressed: () =>
                              showAddEmergencyContactDialog(context, ref),
                          variant: ClayButtonVariant.outline,
                          size: ClayButtonSize.small,
                          isFullWidth: true,
                          child: Text(l10n.crisisAddContactButton),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Professional support, alongside the helplines — some people
                  // need a person in a room, not a number.
                  ClayButton(
                    icon: const Icon(Icons.local_hospital_outlined, size: 20),
                    onPressed: () {
                      if (onFindSupport != null) {
                        onFindSupport!();
                        return;
                      }
                      final router = GoRouter.of(context);
                      onDismiss();
                      router.push('/centres');
                    },
                    variant: ClayButtonVariant.outline,
                    size: ClayButtonSize.large,
                    isFullWidth: true,
                    child: Text(l10n.crisisFindSupport),
                  ),

                  const SizedBox(height: 12),

                  // Dismiss button
                  Row(
                    children: [
                      Expanded(
                        child: ClayButton(
                          icon: const Icon(Icons.close_rounded, size: 20),
                          onPressed: onDismiss,
                          variant: ClayButtonVariant.ghost,
                          size: ClayButtonSize.large,
                          isFullWidth: true,
                          child: Text(l10n.backToChat),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ClayButton(
                          icon: const Icon(Icons.psychology_rounded, size: 20),
                          onPressed: onDismiss,
                          variant: ClayButtonVariant.primary,
                          size: ClayButtonSize.large,
                          isFullWidth: true,
                          child: Text(l10n.mitrTalkTitle),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _dial(BuildContext context, String number) async {
    final l10n = AppLocalizations.of(context)!;
    final uri = Uri.parse('tel:$number');
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.dialFallback(number))),
      );
    }
  }
}

class _HelplineButton extends StatelessWidget {
  const _HelplineButton({
    required this.icon,
    required this.label,
    required this.number,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String number;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ClayButton(
      icon: Icon(icon, size: 22),
      onPressed: onTap,
      variant: ClayButtonVariant.outline,
      size: ClayButtonSize.large,
      isFullWidth: true,
      padding: const EdgeInsets.all(16),
      borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                number,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
