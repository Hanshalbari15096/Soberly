import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/design.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../models/content_item.dart' as lib_model;
import '../providers/library_providers.dart';

/// Offline library: everything here ships in the APK, so the whole screen
/// works with the radio off. "Saving" an item is a local commit, not a fetch.
class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  lib_model.ContentType? _filter;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final locale = l10n.localeName;

    final itemsAsync =
        ref.watch(contentItemsProvider((locale: locale, type: _filter)));

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Space.gutter, Space.md, Space.gutter, 0),
            child: Text(l10n.libraryTitle, style: AppType.screenTitle(b)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Space.gutter, Space.sm, Space.gutter, Space.sm),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterPill(
                    label: l10n.filterAll,
                    selected: _filter == null,
                    onTap: () => setState(() => _filter = null),
                  ),
                  const SizedBox(width: Space.xs),
                  _FilterPill(
                    label: l10n.filterArticles,
                    selected: _filter == lib_model.ContentType.article,
                    onTap: () =>
                        setState(() => _filter = lib_model.ContentType.article),
                  ),
                  const SizedBox(width: Space.xs),
                  _FilterPill(
                    label: l10n.filterAudio,
                    selected: _filter == lib_model.ContentType.audio,
                    onTap: () =>
                        setState(() => _filter = lib_model.ContentType.audio),
                  ),
                  const SizedBox(width: Space.xs),
                  _FilterPill(
                    label: l10n.filterVideo,
                    selected: _filter == lib_model.ContentType.video,
                    onTap: () =>
                        setState(() => _filter = lib_model.ContentType.video),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: itemsAsync.when(
              data: (items) {
                if (items.isEmpty) {
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(
                      Space.gutter,
                      Space.sm,
                      Space.gutter,
                      Space.navClearance,
                    ),
                    children: [
                      _EmptyState(
                        icon: Icons.library_books_rounded,
                        title: l10n.libraryEmptyTitle,
                        subtitle: l10n.libraryEmptySubtitle,
                      ),
                    ],
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    Space.gutter,
                    Space.xs,
                    Space.gutter,
                    Space.navClearance,
                  ),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: Space.sm),
                  itemBuilder: (context, index) => _ContentCard(
                    item: items[index],
                    locale: locale,
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, __) => ListView(
                padding: const EdgeInsets.all(Space.gutter),
                children: [
                  _EmptyState(
                    icon: Icons.error_outline_rounded,
                    title: l10n.loadErrorTitle,
                    subtitle: l10n.loadErrorSubtitle,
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

/// Filter pill. Selected is a solid dark pill, unselected is quiet glass —
/// the same hierarchy as the segmented control, one level down.
class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final cs = Theme.of(context).colorScheme;
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final reduceTransparency = MediaQuery.maybeHighContrastOf(context) ?? false;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: PressableScale(
        pressedScale: 0.96,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: Radii.chipR,
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: AnimatedContainer(
                duration: reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                alignment: Alignment.center,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: selected
                      ? cs.primary
                      : (reduceTransparency
                          ? (b == Brightness.dark
                              ? const Color(0xFF1F2429)
                              : const Color(0xFFF6F2EA))
                          : cs.primaryContainer.withValues(
                              alpha: b == Brightness.dark ? 0.22 : 0.55)),
                  borderRadius: Radii.chipR,
                  border: Border.all(
                    color: selected
                        ? Colors.white.withValues(alpha: 0.35)
                        : Colors.white.withValues(
                            alpha: b == Brightness.dark ? 0.16 : 0.55),
                    width: 0.9,
                  ),
                ),
                child: Text(
                  label,
                  style: AppType.label(b, weight: FontWeight.w600).copyWith(
                    fontSize: 13.5,
                    color: selected ? cs.onPrimary : AppType.ink(b),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContentCard extends ConsumerWidget {
  const _ContentCard({required this.item, required this.locale});

  final lib_model.ContentItem item;
  final String locale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final saved = ref.watch(downloadStatusProvider(item.id)).valueOrNull ??
        item.downloaded;

    final tone = switch (item.type) {
      lib_model.ContentType.article => AccentTone.sand,
      lib_model.ContentType.audio => AccentTone.teal,
      lib_model.ContentType.video => AccentTone.sky,
    };
    final t = Tone.fromTheme(context, tone);

    final meta = [
      item.getTypeLabel(locale),
      if (item.sourceName != null && item.sourceName!.isNotEmpty)
        item.sourceName!,
      if (item.durationSeconds != null) item.getFormattedDuration(),
    ].join(' · ');

    return GlassPanel(
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.20 : 0.16,
      padding:
          const EdgeInsets.fromLTRB(Space.md, Space.sm, Space.md, Space.md),
      animatePress: false,
      semanticLabel: item.getTitle(locale),
      onTap: () => context.push('/library/detail/${item.id}', extra: item),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(item.typeIcon,
                  size: 15, color: t.ink.withValues(alpha: 0.85)),
              const SizedBox(width: 6),
              Expanded(
                  child: Text(meta,
                      style: AppType.meta(b).copyWith(fontSize: 12))),
              if (saved)
                _SavedPill(label: l10n.downloaded)
              else
                Icon(
                  item.externalUrl != null
                      ? Icons.open_in_new_rounded
                      : Icons.arrow_outward_rounded,
                  size: 16,
                  color: t.deep,
                ),
            ],
          ),
          const SizedBox(height: Space.xs),
          Text(
            item.getTitle(locale),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppType.cardTitle(b).copyWith(fontSize: 21),
          ),
          const SizedBox(height: 4),
          Text(
            item.getDescription(locale),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppType.bodyMuted(b),
          ),
        ],
      ),
    );
  }
}

class _SavedPill extends StatelessWidget {
  const _SavedPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, AccentTone.sage);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color:
            Colors.white.withValues(alpha: b == Brightness.dark ? 0.10 : 0.62),
        borderRadius: Radii.chipR,
        border: Border.all(
          color: Colors.white
              .withValues(alpha: b == Brightness.dark ? 0.18 : 0.75),
          width: 0.8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppType.meta(b).copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppType.ink(b),
            ),
          ),
          const SizedBox(width: 5),
          Icon(Icons.check_circle_rounded, size: 12, color: t.deep),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, AccentTone.sand);

    return GlassPanel(
      padding:
          const EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.xxl),
      child: Column(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
                color: t.fill.withValues(alpha: 0.8), shape: BoxShape.circle),
            child: Icon(icon, size: 24, color: t.ink),
          ),
          const SizedBox(height: Space.md),
          Text(title,
              style: AppType.cardTitle(b).copyWith(fontSize: 19),
              textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Text(subtitle, style: AppType.meta(b), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
