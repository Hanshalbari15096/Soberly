import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../models/community_content.dart';

class WisdomDetailScreen extends ConsumerWidget {
  const WisdomDetailScreen({super.key, required this.wisdom});

  final PeerWisdom wisdom;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final locale = l10n.localeName;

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
        title: Text(l10n.wisdomHeading),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quote
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: ClayTokens.accentLight,
                  borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
                  border: Border.all(color: ClayTokens.accent.withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.format_quote_rounded,
                      size: 32,
                      color: ClayTokens.accent.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '"${wisdom.text}"',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontStyle: FontStyle.italic,
                        height: 1.5,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Author and clean time
              Row(
                children: [
                  ClayAvatar(
                    radius: 24,
                    backgroundColor: ClayTokens.accentLight,
                    child: Icon(
                      Icons.lightbulb_rounded,
                      size: 20,
                      color: ClayTokens.accent,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          wisdom.authorAlias,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          wisdom.getFormattedCleanTime(locale),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: ClayTokens.accent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Tags
              if (wisdom.tags.isNotEmpty) ...[
                Text(
                  'Tags',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: wisdom.tags.map((tag) {
                    return ClayChip(
                      label: '#$tag',
                      onSelected: (_) {},
                      variant: ClayChipVariant.outline,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),
              ],

              // Stats
              ClayCard(
                depth: ClayDepth.level1,
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Expanded(
                      child: _StatItem(
                        label: l10n.wisdomUpvotes,
                        value: wisdom.upvotes.toString(),
                        icon: Icons.thumb_up_alt_rounded,
                        color: ClayTokens.accent,
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 40,
                      color: ClayTokens.clayDark.withValues(alpha: 0.15),
                    ),
                    Expanded(
                      child: _StatItem(
                        label: l10n.wisdomCleanTime,
                        value: wisdom.getFormattedCleanTime(locale),
                        icon: Icons.local_fire_department_rounded,
                        color: ClayTokens.accent,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Share button
              ClayButton(
                icon: const Icon(Icons.share_rounded, size: 20),
                onPressed: () => Share.share(
                  l10n.shareWisdomText(
                    wisdom.text,
                    wisdom.authorAlias,
                    wisdom.cleanDays,
                  ),
                ),
                variant: ClayButtonVariant.outline,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(l10n.shareLabel),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(ClayTokens.radiusSmall),
          ),
          child: Icon(icon, size: 22, color: color),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}