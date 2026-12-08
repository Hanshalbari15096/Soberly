import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/glass.dart';
import '../widgets/journal_tab.dart';

/// Standalone Journal screen, reachable from Home, Mitr and the tracker tab.
///
/// The content is the same [JournalTab] widget the Trackers shell mounts, so
/// there is exactly one implementation of mood logging.
class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                Space.gutter,
                Space.xs,
                Space.gutter,
                0,
              ),
              child: Row(
                children: [
                  GlassIconButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    iconSize: 16,
                    tooltip: l10n.backLabel,
                    onTap: () =>
                        context.canPop() ? context.pop() : context.go('/home'),
                  ),
                  const SizedBox(width: Space.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.journalTitle, style: AppType.screenTitle(b)),
                        Text(
                          l10n.journalSubtitle,
                          style: AppType.meta(b).copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Space.sm),
            const Expanded(
              child: JournalTab(
                padding: EdgeInsets.fromLTRB(
                  Space.gutter,
                  Space.xs,
                  Space.gutter,
                  Space.xxl,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
