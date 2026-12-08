import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:go_router/go_router.dart';

import '../../../app/theme/design.dart';
import '../../../core/db/database.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/clay_widgets.dart';
import '../../craving/providers/craving_providers.dart';
import '../providers/journal_providers.dart';
import 'insights_card.dart';

/// Mood check-in, weekly insight and the list of journal entries.
///
/// Mounted both as the third tab of Trackers and as its own `/journal` route so
/// the Home recommendation can deep-link straight into it.
class JournalTab extends ConsumerWidget {
  const JournalTab({super.key, this.padding});

  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final entries = ref.watch(journalEntriesProvider);

    return ListView(
      padding: padding ??
          const EdgeInsets.fromLTRB(
            Space.gutter,
            Space.xs,
            Space.gutter,
            Space.navClearance,
          ),
      children: [
        const _MoodCheckInCard(),
        const SizedBox(height: Space.md),
        const _MoodWeekStrip(),
        const SizedBox(height: Space.lg),
        const _TodayUrgesBanner(),
        const SizedBox(height: Space.md),
        const InsightsCard(),
        const SizedBox(height: Space.lg),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.journalRecent,
                style: AppType.section(b).copyWith(fontSize: 18),
              ),
            ),
            GlassPillButton(
              label: l10n.journalNewEntry,
              icon: Icons.edit_rounded,
              onTap: () => _openComposer(context),
            ),
          ],
        ),
        const SizedBox(height: Space.sm),
        entries.when(
          data: (list) {
            if (list.isEmpty) {
              return GlassPanel(
                tier: GlassTier.thin,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.journalEmptyTitle, style: AppType.cardTitle(b)),
                    const SizedBox(height: 4),
                    Text(
                      l10n.journalEmptyBody,
                      style: AppType.meta(b).copyWith(height: 1.5),
                    ),
                  ],
                ),
              );
            }
            return Column(
              children: [
                for (final entry in list.take(30)) ...[
                  _EntryTile(entry: entry),
                  const SizedBox(height: Space.xs),
                ],
              ],
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.only(top: Space.xl),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, __) => Text(l10n.loadErrorTitle, style: AppType.meta(b)),
        ),
      ],
    );
  }
}

class _TodayUrgesBanner extends ConsumerWidget {
  const _TodayUrgesBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final cravingsToday = ref.watch(cravingsTodayProvider).valueOrNull ?? 0;
    final triggers = ref.watch(recentTriggersProvider).valueOrNull ?? const [];

    return GlassPanel(
      tier: GlassTier.thin,
      padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: Space.sm),
      onTap: () => _openComposer(context),
      child: Row(
        children: [
          GlassChip(
            label: l10n.todayUrgesBadge(cravingsToday),
            tone: cravingsToday > 0 ? AccentTone.sand : AccentTone.teal,
          ),
          const SizedBox(width: Space.xs),
          Expanded(
            child: Text(
              triggers.isNotEmpty ? triggers.first.key : l10n.journalNewEntry,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
          const SizedBox(width: 4),
          TextButton(
            onPressed: () => context.push('/craving/log'),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(l10n.logCraving),
          ),
        ],
      ),
    );
  }
}

/// Five faces, one tap to log a mood. The note is optional on purpose: a
/// check-in must cost less than opening a text box.
class _MoodCheckInCard extends ConsumerStatefulWidget {
  const _MoodCheckInCard();

  @override
  ConsumerState<_MoodCheckInCard> createState() => _MoodCheckInCardState();
}

class _MoodCheckInCardState extends ConsumerState<_MoodCheckInCard> {
  final _note = TextEditingController();
  int? _selected;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final mood = _selected;
    if (mood == null) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    await ref.read(journalControllerProvider).addEntry(
      mood: mood,
      body: _note.text,
      tags: const ['check-in'],
    );
    if (!mounted) return;
    _note.clear();
    setState(() => _selected = null);
    messenger.showSnackBar(SnackBar(content: Text(l10n.journalSaved)));
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final todayMood = ref.watch(todayMoodProvider);

    return GlassPanel(
      radius: Radii.panel,
      tier: GlassTier.thick,
      padding:
          const EdgeInsets.fromLTRB(Space.lg, Space.lg, Space.lg, Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.journalMoodToday,
                  style: AppType.cardTitle(b).copyWith(fontSize: 18),
                ),
              ),
              if (todayMood != null)
                GlassChip(
                  label: l10n.copingDoneToday,
                  tone: AccentTone.teal,
                  icon: Icons.check_rounded,
                ),
            ],
          ),
          const SizedBox(height: Space.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var mood = 1; mood <= 5; mood++)
                _MoodFace(
                  mood: mood,
                  selected: _selected == mood,
                  onTap: () => setState(() => _selected = mood),
                ),
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            child: _selected == null
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(top: Space.sm),
                    child: Column(
                      children: [
                        Text(
                          moodLabel(l10n, _selected!),
                          style: AppType.label(b).copyWith(
                            color: Tone.fromTheme(
                              context,
                              moodTone(_selected!),
                            ).ink,
                          ),
                        ),
                        const SizedBox(height: Space.sm),
                        ClayTextField(
                          controller: _note,
                          maxLines: 3,
                          minLines: 1,
                          hint: l10n.journalBodyHint,
                        ),
                        const SizedBox(height: Space.sm),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ClayButton(
                            icon: const Icon(Icons.check_rounded, size: 18),
                            onPressed: _save,
                            size: ClayButtonSize.medium,
                            child: Text(l10n.journalSave),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _MoodFace extends StatelessWidget {
  const _MoodFace({
    required this.mood,
    required this.selected,
    required this.onTap,
  });

  final int mood;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final tone = Tone.fromTheme(context, moodTone(mood));

    return Semantics(
      button: true,
      selected: selected,
      label: moodLabel(l10n, mood),
      child: PressableScale(
        pressedScale: 0.9,
        child: InkResponse(
          radius: 28,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 52,
            height: 56,
            decoration: BoxDecoration(
              color:
                  selected ? tone.fill : AppType.ink(b).withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: selected
                    ? Colors.white.withValues(alpha: 0.75)
                    : AppType.ink(b).withValues(alpha: 0.07),
                width: selected ? 1.2 : 0.8,
              ),
            ),
            child: Icon(
              moodIcon(mood),
              size: selected ? 28 : 26,
              color: selected ? tone.ink : AppType.inkMuted(b),
            ),
          ),
        ),
      ),
    );
  }
}

/// Seven dots for the current week: filled when a check-in exists that day.
class _MoodWeekStrip extends ConsumerWidget {
  const _MoodWeekStrip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final series = ref.watch(moodSeriesProvider(7));
    final streak = ref.watch(journalStreakProvider);
    final locale = Localizations.localeOf(context).toString();

    return GlassPanel(
      tier: GlassTier.thin,
      padding: const EdgeInsets.symmetric(
        horizontal: Space.md,
        vertical: Space.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.insightsWeekOf,
                style: AppType.meta(b).copyWith(fontWeight: FontWeight.w600),
              ),
              const Spacer(),
              Text(
                l10n.journalStreak(streak),
                style: AppType.meta(b).copyWith(fontSize: 11.5),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final point in series)
                Column(
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: point.mood == null
                            ? AppType.ink(b).withValues(alpha: 0.05)
                            : Tone.fromTheme(context, moodTone(point.mood!))
                                .fill,
                        border: Border.all(
                          color: AppType.ink(b).withValues(alpha: 0.06),
                        ),
                      ),
                      child: Text(
                        '${point.mood ?? ''}',
                        style: AppType.meta(b).copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: point.mood == null
                              ? AppType.inkMuted(b)
                              : Tone.fromTheme(
                                  context,
                                  moodTone(point.mood!),
                                ).ink,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat.E(locale).format(point.date),
                      style: AppType.meta(b).copyWith(fontSize: 9.5),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EntryTile extends ConsumerWidget {
  const _EntryTile({required this.entry});

  final JournalEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final tone = Tone.fromTheme(context, moodTone(entry.mood));
    final tags = tagsOf(entry);

    return GlassPanel(
      tier: GlassTier.thin,
      padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
      onTap: () => _showEntry(context, ref, entry),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: tone.fill,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(moodIcon(entry.mood), size: 17, color: tone.ink),
          ),
          const SizedBox(width: Space.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        entry.title.isEmpty
                            ? moodLabel(l10n, entry.mood)
                            : entry.title,
                        style: AppType.body(b)
                            .copyWith(fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      DateFormat.MMMd(
                        Localizations.localeOf(context).toString(),
                      ).format(entry.createdAt),
                      style: AppType.meta(b).copyWith(fontSize: 11),
                    ),
                  ],
                ),
                if (entry.body.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    entry.body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppType.meta(b).copyWith(height: 1.4),
                  ),
                ],
                if (tags.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 5,
                    runSpacing: 4,
                    children: [
                      for (final tag in tags.take(3))
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2.5,
                          ),
                          decoration: BoxDecoration(
                            color: AppType.ink(b).withValues(alpha: 0.05),
                            borderRadius: Radii.chipR,
                          ),
                          child: Text(
                            '#$tag',
                            style: AppType.meta(b).copyWith(fontSize: 10),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void _showEntry(BuildContext context, WidgetRef ref, JournalEntry entry) {
  final l10n = AppLocalizations.of(context)!;
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      final b = AppType.brightnessOf(sheetContext);
      return GlassPanel(
        radius: Radii.panel,
        tier: GlassTier.thick,
        blur: true,
        padding: const EdgeInsets.fromLTRB(
          Space.lg,
          Space.lg,
          Space.lg,
          Space.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    entry.title.isEmpty ? l10n.journalTitle : entry.title,
                    style: AppType.section(b),
                  ),
                ),
                Icon(
                  moodIcon(entry.mood),
                  color: Tone.fromTheme(sheetContext, moodTone(entry.mood)).ink,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              DateFormat.yMMMEd(
                Localizations.localeOf(sheetContext).toString(),
              ).format(entry.createdAt),
              style: AppType.meta(b),
            ),
            if (entry.body.isNotEmpty) ...[
              const SizedBox(height: Space.md),
              Text(
                entry.body,
                style: AppType.body(b).copyWith(height: 1.6),
              ),
            ],
            const SizedBox(height: Space.lg),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    label: Text(l10n.journalDeleteConfirm),
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      ref.read(journalControllerProvider).deleteEntry(entry.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.journalDeleted)),
                      );
                    },
                  ),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  flex: 2,
                  child: ClayButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    size: ClayButtonSize.medium,
                    isFullWidth: true,
                    child: Text(l10n.closeLabel),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

/// Full composer for a longer entry.
Future<void> _openComposer(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _ComposerSheet(),
  );
}

class _ComposerSheet extends ConsumerStatefulWidget {
  const _ComposerSheet();

  @override
  ConsumerState<_ComposerSheet> createState() => _ComposerSheetState();
}

class _ComposerSheetState extends ConsumerState<_ComposerSheet> {
  final _title = TextEditingController();
  final _body = TextEditingController();
  final _selectedTags = <String>{};
  int _mood = 3;

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  bool get _canSave =>
      _title.text.trim().isNotEmpty || _body.text.trim().isNotEmpty;

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    await ref.read(journalControllerProvider).addEntry(
          mood: _mood,
          title: _title.text,
          body: _body.text,
          tags: _selectedTags,
        );
    if (!mounted) return;
    Navigator.of(context).pop();
    messenger.showSnackBar(SnackBar(content: Text(l10n.journalSaved)));
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: GlassPanel(
        radius: Radii.panel,
        tier: GlassTier.thick,
        blur: true,
        padding: const EdgeInsets.fromLTRB(
          Space.lg,
          Space.lg,
          Space.lg,
          Space.xl,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child:
                        Text(l10n.journalNewEntry, style: AppType.section(b)),
                  ),
                  GlassIconButton(
                    icon: Icons.close_rounded,
                    size: 36,
                    iconSize: 18,
                    tooltip: l10n.closeLabel,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: Space.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (var mood = 1; mood <= 5; mood++)
                    _MoodFace(
                      mood: mood,
                      selected: _mood == mood,
                      onTap: () => setState(() => _mood = mood),
                    ),
                ],
              ),
              const SizedBox(height: Space.md),
              ClayTextField(
                controller: _title,
                hint: l10n.journalTitleHint,
                textInputAction: TextInputAction.next,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: Space.sm),
              ClayTextField(
                controller: _body,
                hint: l10n.journalBodyHint,
                maxLines: 5,
                minLines: 3,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: Space.md),
              Text(l10n.journalTagsLabel, style: AppType.meta(b)),
              const SizedBox(height: Space.xs),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  for (final tag in journalTagSuggestions)
                    GlassChip(
                      label: '#$tag',
                      tone: AccentTone.sky,
                      selected: _selectedTags.contains(tag),
                      onTap: () => setState(() {
                        if (!_selectedTags.remove(tag)) _selectedTags.add(tag);
                      }),
                    ),
                ],
              ),
              const SizedBox(height: Space.lg),
              ClayButton(
                icon: const Icon(Icons.check_rounded, size: 18),
                onPressed: _canSave ? _save : null,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(l10n.journalSave),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---- Shared mood helpers ------------------------------------------------

String moodLabel(AppLocalizations l10n, int mood) => switch (mood) {
      1 => l10n.moodVerySad,
      2 => l10n.moodSad,
      3 => l10n.moodNeutral,
      4 => l10n.moodHappy,
      _ => l10n.moodVeryHappy,
    };

IconData moodIcon(int mood) => switch (mood) {
      1 => Icons.sentiment_very_dissatisfied_rounded,
      2 => Icons.sentiment_dissatisfied_rounded,
      3 => Icons.sentiment_neutral_rounded,
      4 => Icons.sentiment_satisfied_rounded,
      _ => Icons.sentiment_very_satisfied_rounded,
    };

AccentTone moodTone(int mood) => switch (mood) {
      1 => AccentTone.coral,
      2 => AccentTone.rose,
      3 => AccentTone.sand,
      4 => AccentTone.sky,
      _ => AccentTone.teal,
    };
