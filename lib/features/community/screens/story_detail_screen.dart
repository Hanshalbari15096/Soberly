import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../models/community_content.dart';

class StoryDetailScreen extends ConsumerWidget {
  const StoryDetailScreen({super.key, required this.story});

  final RecoveryStory story;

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
        title: Text(story.getCategoryLabel(locale)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with category and clean time
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _categoryColor(story.category).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
                    ),
                    child: Text(
                      story.getCategoryLabel(locale),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: _categoryColor(story.category),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: ClayTokens.accentLight,
                      borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.local_fire_department_rounded,
                          size: 14,
                          color: ClayTokens.accent,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          story.getFormattedCleanTime(locale),
                          style: theme.textTheme.labelMedium?.copyWith(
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

              // Title
              Text(
                story.title,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),

              // Author and date
              Row(
                children: [
                  ClayAvatar(
                    radius: 20,
                    backgroundColor: ClayTokens.primaryContainer,
                    child: Text(
                      story.authorAlias.isNotEmpty
                          ? story.authorAlias[0].toUpperCase()
                          : '?',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: ClayTokens.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          story.authorAlias,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (story.createdAt != null)
                          Text(
                            'Shared ${_formatDate(story.createdAt!, l10n.localeName)}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Category and clean time badges
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _Badge(
                    label: story.getCategoryLabel(locale),
                    color: _categoryColor(story.category),
                    icon: _categoryIcon(story.category),
                  ),
                  _Badge(
                    label: story.getFormattedCleanTime(locale),
                    color: ClayTokens.accent,
                    icon: Icons.local_fire_department_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Content
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
                ),
                child: Text(
                  story.content,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    height: 1.7,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Author card
              ClayCard(
                depth: ClayDepth.level1,
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    ClayAvatar(
                      radius: 28,
                      backgroundColor: ClayTokens.primaryContainer,
                      child: Text(
                        story.authorAlias.isNotEmpty
                            ? story.authorAlias[0].toUpperCase()
                            : '?',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: ClayTokens.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            story.authorAlias,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            story.getFormattedCleanTime(AppLocalizations.of(context)!.localeName),
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: ClayTokens.accent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (story.createdAt != null) ...[
                      const SizedBox(width: 12),
                      Text(
                        'Shared ${_formatDate(story.createdAt!, AppLocalizations.of(context)!.localeName)}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Share button
              ClayButton(
                icon: const Icon(Icons.share_rounded, size: 20),
                onPressed: () => Share.share(
                  '${story.title}\n\n${story.content}\n\n— Shared from Soberly',
                  subject: story.title,
                ),
                variant: ClayButtonVariant.outline,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: const Text('Share Story'),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Color _categoryColor(StoryCategory category) {
    switch (category) {
      case StoryCategory.earlyRecovery:
        return Colors.blue;
      case StoryCategory.longTerm:
        return Colors.purple;
      case StoryCategory.familySupport:
        return Colors.pink;
      case StoryCategory.professionalHelp:
        return Colors.teal;
      case StoryCategory.spiritual:
        return Colors.deepOrange;
      case StoryCategory.other:
        return Colors.grey;
    }
  }

  IconData _categoryIcon(StoryCategory category) {
    switch (category) {
      case StoryCategory.earlyRecovery:
        return Icons.emoji_events_rounded;
      case StoryCategory.longTerm:
        return Icons.military_tech_rounded;
      case StoryCategory.familySupport:
        return Icons.favorite_rounded;
      case StoryCategory.professionalHelp:
        return Icons.medical_services_rounded;
      case StoryCategory.spiritual:
        return Icons.self_improvement_rounded;
      case StoryCategory.other:
        return Icons.category_rounded;
    }
  }

  String _formatDate(DateTime date, String locale) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (locale == 'hi') {
      if (diff.inDays < 30) return '${diff.inDays} दिन पहले';
      if (diff.inDays < 365) return '${(diff.inDays / 30).floor()} महीने पहले';
      return '${(diff.inDays / 365).floor()} साल पहले';
    }
    if (diff.inDays < 30) return '${diff.inDays}d ago';
    if (diff.inDays < 365) return '${(diff.inDays / 30).floor()}mo ago';
    return '${(diff.inDays / 365).floor()}y ago';
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}