import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../providers/community_providers.dart';
import '../../trackers/providers/tracker_providers.dart';

class NewPledgeScreen extends ConsumerStatefulWidget {
  const NewPledgeScreen({super.key});

  @override
  ConsumerState<NewPledgeScreen> createState() => _NewPledgeScreenState();
}

class _NewPledgeScreenState extends ConsumerState<NewPledgeScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _submitPledge() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    final l10n = AppLocalizations.of(context)!;
    await ref.read(communityRepositoryProvider).addPledge(
      text: text,
      locale: l10n.localeName,
    );
    ref.invalidate(pledgesProvider);
    ref.invalidate(quitDateProvider);
    ref.invalidate(recoveryStatsProvider);

    if (mounted) {
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Pledge added to the wall! 💪'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        leading: ClayButton(
          icon: const Icon(Icons.close_rounded, size: 20),
          semanticLabel: l10n.closeLabel,
          onPressed: () => context.pop(),
          variant: ClayButtonVariant.ghost,
          size: ClayButtonSize.small,
          padding: const EdgeInsets.all(8),
          child: const SizedBox.shrink(),
        ),
        title: Text(l10n.pledgeTitle),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Commitment',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Write your personal pledge. It will be shared anonymously on the pledge wall to inspire others.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(height: 24),

              ClayTextField(
                controller: _controller,
                focusNode: _focusNode,
                maxLines: 6,
                minLines: 4,
                hint: 'I promise to...',
                textInputAction: TextInputAction.newline,
              ),

              const SizedBox(height: 24),

              // Quick suggestions
              Text(
                'Or start with one of these:',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _SuggestionChip(
                    label: 'One day at a time',
                    onTap: () {
                      _controller.text = 'One day at a time. I choose recovery today.';
                    },
                  ),
                  _SuggestionChip(
                    label: 'I choose recovery',
                    onTap: () {
                      _controller.text = 'I choose recovery today and every day after.';
                    },
                  ),
                  _SuggestionChip(
                    label: 'For my family',
                    onTap: () {
                      _controller.text = 'My family deserves the real me. Today I choose them.';
                    },
                  ),
                  _SuggestionChip(
                    label: 'I forgive myself',
                    onTap: () {
                      _controller.text = 'I forgive myself for yesterday. Today is a new chance.';
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Submit button
              ClayButton(
                icon: const Icon(Icons.flag_rounded, size: 20),
                onPressed: _submitPledge,
                variant: ClayButtonVariant.primary,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text('Add to Wall'),
              ),
              const SizedBox(height: 12),

              // Cancel button
              ClayButton(
                icon: const Icon(Icons.close_rounded, size: 20),
                onPressed: () => context.pop(),
                variant: ClayButtonVariant.ghost,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ClayChip(
      label: label,
      onSelected: (_) => onTap(),
      variant: ClayChipVariant.outline,
    );
  }
}