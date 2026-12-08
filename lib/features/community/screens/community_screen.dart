import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/design.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../onboarding/screens/persona_screen.dart';
import '../models/community_content.dart';
import '../providers/community_providers.dart';

/// Community: three walls of the same house — stories, peer wisdom, pledges.
///
/// The layout is one header + one segmented control + one scrolling wall, so
/// switching a tab never moves the title or the controls under the finger.
class CommunityScreen extends ConsumerStatefulWidget {
  const CommunityScreen({super.key});

  @override
  ConsumerState<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends ConsumerState<CommunityScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: ref.read(communityTabProvider),
    );
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;
      if (ref.read(communityTabProvider) != _tabController.index) {
        ref.read(communityTabProvider.notifier).state = _tabController.index;
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _select(int index) {
    setState(() => _tabController.animateTo(index));
    ref.read(communityTabProvider.notifier).state = index;
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final index = ref.watch(communityTabProvider);

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Space.gutter, Space.xs, Space.gutter, 0),
            child: _CommunityHeader(),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Space.gutter, Space.md, Space.gutter, 0),
            child: Text(
              l10n.communityScreenTitle,
              style: AppType.screenTitle(b),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Space.gutter, Space.md, Space.gutter, Space.sm),
            child: GlassSegmented<int>(
              selected: index,
              onChanged: _select,
              segments: {
                0: l10n.communityTabStories,
                1: l10n.communityTabWisdom,
                2: l10n.communityTabPledges,
              },
            ),
          ),
          Expanded(
            // See tracker_dashboard_screen: the app-level pager owns horizontal
            // swipes, so nested views must not consume them.
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                _StoriesTab(),
                _WisdomTab(),
                _PledgesTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CommunityHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        Text(l10n.appTitle, style: AppType.wordmark(b)),
        const Spacer(),
        GlassIconButton(
          icon: Icons.settings_rounded,
          size: 44,
          iconSize: 20,
          tooltip: l10n.settingsTitle,
          onTap: () => context.push('/settings'),
        ),
      ],
    );
  }
}

/// Scroll chrome shared by all three walls: heading, subtitle, then content.
/// "For you / Everyone" toggle that narrows a wall to the user's role.
///
/// It is a preference, not a lock: the tab falls back to everything when the
/// narrowed set turns out empty.
class _PersonaFilter extends ConsumerWidget {
  const _PersonaFilter();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final forYou = ref.watch(communityPersonaOnlyProvider);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        GlassChip(
          label: l10n.communityForYou,
          tone: AccentTone.teal,
          icon: Icons.person_rounded,
          selected: forYou,
          onTap: () =>
              ref.read(communityPersonaOnlyProvider.notifier).state = true,
        ),
        GlassChip(
          label: l10n.communityEveryone,
          tone: AccentTone.sky,
          icon: Icons.public_rounded,
          selected: !forYou,
          onTap: () =>
              ref.read(communityPersonaOnlyProvider.notifier).state = false,
        ),
      ],
    );
  }
}

class _WallScaffold extends StatelessWidget {
  const _WallScaffold({
    required this.heading,
    required this.subtitle,
    required this.child,
    this.trailing,
    this.actions,
    this.filters,
  });

  final String heading;
  final String subtitle;
  final Widget child;
  final Widget? trailing;
  final Widget? actions;
  final Widget? filters;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
          Space.gutter, Space.xs, Space.gutter, Space.navClearance),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(heading, style: AppType.section(b))),
            if (actions != null) actions!,
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child:
                  Text(subtitle, style: AppType.meta(b).copyWith(height: 1.4)),
            ),
            if (trailing != null) ...[
              const SizedBox(width: Space.xs),
              trailing!
            ],
          ],
        ),
        const SizedBox(height: Space.md),
        if (filters != null) ...[filters!, const SizedBox(height: Space.sm)],
        child,
      ],
    );
  }
}

class _StoriesTab extends ConsumerWidget {
  const _StoriesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = l10n.localeName;
    final category = ref.watch(storyCategoryFilterProvider);
    final persona = ref.watch(selectedPersonaProvider);
    final personaOnly = ref.watch(communityPersonaOnlyProvider);
    final storiesAsync =
        ref.watch(storiesProvider((locale: locale, category: category)));

    return _WallScaffold(
      heading: l10n.communityStoriesHeading,
      subtitle: l10n.communityStoriesSubtitle,
      filters: const _PersonaFilter(),
      actions: PopupMenuButton<StoryCategory?>(
        tooltip: l10n.allStories,
        icon: Icon(
          Icons.tune_rounded,
          size: 18,
          color: AppType.inkMuted(AppType.brightnessOf(context)),
        ),
        onSelected: (value) =>
            ref.read(storyCategoryFilterProvider.notifier).state = value,
        itemBuilder: (context) => [
          PopupMenuItem(value: null, child: Text(l10n.allStories)),
          for (final c in StoryCategory.values)
            PopupMenuItem(value: c, child: Text(_categoryLabel(c, locale))),
        ],
      ),
      child: storiesAsync.when(
        data: (stories) {
          // Narrow to the user's role when asked, but never leave the wall
          // empty: if nothing matches, show everything.
          final categories = storyCategoriesForPersona(persona);
          final narrowed = stories
              .where((story) => categories.contains(story.category))
              .toList();
          final visible =
              personaOnly && narrowed.isNotEmpty ? narrowed : stories;
          if (visible.isEmpty) {
            return _EmptyState(
              icon: Icons.auto_stories_rounded,
              title: l10n.emptyStoriesTitle,
              subtitle: l10n.emptyStoriesSubtitle,
              tone: AccentTone.rose,
            );
          }
          return Column(
            children: [
              for (var i = 0; i < visible.length; i++) ...[
                if (i > 0) const SizedBox(height: Space.sm),
                _StoryCard(
                  story: visible[i],
                  onTap: () => context.push(
                    '/community/story/${visible[i].id}',
                    extra: visible[i],
                  ),
                ),
              ],
            ],
          );
        },
        loading: () => const Padding(
          padding: EdgeInsets.only(top: 48),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (_, __) => _EmptyState(
          icon: Icons.error_outline_rounded,
          title: l10n.loadErrorTitle,
          subtitle: l10n.loadErrorSubtitle,
          tone: AccentTone.sand,
        ),
      ),
    );
  }
}

class _WisdomTab extends ConsumerWidget {
  const _WisdomTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = l10n.localeName;
    final tag = ref.watch(wisdomTagFilterProvider);
    final persona = ref.watch(selectedPersonaProvider);
    final personaOnly = ref.watch(communityPersonaOnlyProvider);
    final wisdomAsync = ref.watch(wisdomProvider((locale: locale, tag: tag)));

    return _WallScaffold(
      heading: l10n.wisdomHeading,
      subtitle: l10n.wisdomSubtitle,
      filters: const _PersonaFilter(),
      actions: PopupMenuButton<String?>(
        tooltip: l10n.allTopics,
        icon: Icon(
          Icons.tune_rounded,
          size: 18,
          color: AppType.inkMuted(AppType.brightnessOf(context)),
        ),
        onSelected: (value) =>
            ref.read(wisdomTagFilterProvider.notifier).state = value,
        itemBuilder: (context) {
          final tagsAsync = ref.watch(wisdomTagsProvider(locale));
          return tagsAsync.when(
            data: (tags) => [
              PopupMenuItem(value: null, child: Text(l10n.allTopics)),
              for (final t in tags) PopupMenuItem(value: t, child: Text('#$t')),
            ],
            loading: () =>
                [PopupMenuItem(enabled: false, child: Text(l10n.allTopics))],
            error: (_, __) => [
              PopupMenuItem(enabled: false, child: Text(l10n.loadErrorTitle))
            ],
          );
        },
      ),
      child: wisdomAsync.when(
        data: (wisdom) {
          // Tag rules only apply while the persona filter is on; awareness has
          // no tag rule at all and reads everything.
          final tags = wisdomTagsForPersona(persona);
          final narrowed = tags == null
              ? wisdom
              : wisdom.where((w) => w.tags.any(tags.contains)).toList();
          final visible =
              personaOnly && narrowed.isNotEmpty ? narrowed : wisdom;
          if (visible.isEmpty) {
            return _EmptyState(
              icon: Icons.lightbulb_outline_rounded,
              title: l10n.emptyWisdomTitle,
              subtitle: l10n.emptyWisdomSubtitle,
              tone: AccentTone.sand,
            );
          }
          return Column(
            children: [
              for (var i = 0; i < visible.length; i++) ...[
                if (i > 0) const SizedBox(height: Space.sm),
                _WisdomCard(wisdom: visible[i]),
              ],
            ],
          );
        },
        loading: () => const Padding(
          padding: EdgeInsets.only(top: 48),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (_, __) => _EmptyState(
          icon: Icons.error_outline_rounded,
          title: l10n.loadErrorTitle,
          subtitle: l10n.loadErrorSubtitle,
          tone: AccentTone.sand,
        ),
      ),
    );
  }
}

class _PledgesTab extends ConsumerWidget {
  const _PledgesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = l10n.localeName;
    final pledgesAsync =
        ref.watch(pledgesProvider((locale: locale, limit: 50)));

    return _WallScaffold(
      heading: l10n.pledgeHeading,
      subtitle: l10n.pledgeSubtitle,
      trailing: ClayButton(
        icon: const Icon(Icons.add_rounded, size: 16),
        size: ClayButtonSize.small,
        onPressed: () => context.push('/community/pledge/new'),
        child: Text(l10n.addPledge),
      ),
      child: pledgesAsync.when(
        data: (pledges) {
          if (pledges.isEmpty) {
            return _EmptyState(
              icon: Icons.format_quote_rounded,
              title: l10n.emptyPledgesTitle,
              subtitle: l10n.emptyPledgesSubtitle,
              tone: AccentTone.teal,
            );
          }
          return Column(
            children: [
              for (var i = 0; i < pledges.length; i++) ...[
                if (i > 0) const SizedBox(height: Space.sm),
                _PledgeCard(pledge: pledges[i]),
              ],
            ],
          );
        },
        loading: () => const Padding(
          padding: EdgeInsets.only(top: 48),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (_, __) => _EmptyState(
          icon: Icons.error_outline_rounded,
          title: l10n.loadErrorTitle,
          subtitle: l10n.loadErrorSubtitle,
          tone: AccentTone.sand,
        ),
      ),
    );
  }
}

/// Story card: who wrote it, what it is called, how it is tagged, how long it
/// takes to read. The title is the loudest thing on the card by design.
class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.story, required this.onTap});

  final RecoveryStory story;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final locale = l10n.localeName;
    final tone = _categoryTone(story.category);
    final t = Tone.fromTheme(context, tone);

    final words = story.content.split(RegExp(r'\s+')).length;
    final minutes = (words / 200).ceil().clamp(1, 60);

    return GlassPanel(
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.16 : 0.22,
      padding: const EdgeInsets.all(Space.md),
      animatePress: false,
      semanticLabel: story.title,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClayAvatar(
                radius: 15,
                backgroundColor: t.fill,
                child: Text(
                  story.authorAlias.isEmpty
                      ? '?'
                      : story.authorAlias.characters.first.toUpperCase(),
                  style: AppType.label(b, weight: FontWeight.w700).copyWith(
                    fontSize: 12,
                    color: t.ink,
                  ),
                ),
              ),
              const SizedBox(width: Space.xs),
              Expanded(
                child: Text(
                  story.authorAlias,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppType.label(b, weight: FontWeight.w500)
                      .copyWith(fontSize: 13),
                ),
              ),
              Text(
                story.getFormattedCleanTime(locale),
                style: AppType.meta(b).copyWith(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: Space.sm),
          Text(
            story.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppType.cardTitle(b),
          ),
          const SizedBox(height: Space.sm),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              GlassChip(
                  label: _categoryLabel(story.category, locale), tone: tone),
              GlassChip(
                label: story.getFormattedCleanTime(locale),
                tone: AccentTone.sand,
                icon: Icons.local_fire_department_rounded,
              ),
            ],
          ),
          const SizedBox(height: Space.sm),
          Row(
            children: [
              Text(l10n.readMinutes(minutes), style: AppType.meta(b)),
              const Spacer(),
              Icon(
                Icons.arrow_outward_rounded,
                size: 15,
                color: AppType.inkMuted(b),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WisdomCard extends StatelessWidget {
  const _WisdomCard({required this.wisdom});

  final PeerWisdom wisdom;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final locale = AppLocalizations.of(context)!.localeName;
    final t = Tone.fromTheme(context, AccentTone.plum);

    return GlassPanel(
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.14 : 0.20,
      animatePress: false,
      semanticLabel: wisdom.text,
      onTap: () =>
          context.push('/community/wisdom/${wisdom.id}', extra: wisdom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.format_quote_rounded,
              size: 22, color: t.deep.withValues(alpha: 0.7)),
          const SizedBox(height: 2),
          Text(wisdom.text,
              style: AppType.cardTitle(b).copyWith(fontSize: 18, height: 1.35)),
          const SizedBox(height: Space.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${wisdom.authorAlias} · ${wisdom.getFormattedCleanTime(locale)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppType.meta(b).copyWith(fontSize: 12),
                ),
              ),
              if (wisdom.upvotes > 0) ...[
                Icon(Icons.thumb_up_alt_rounded,
                    size: 13, color: AppType.inkMuted(b)),
                const SizedBox(width: 4),
                Text('${wisdom.upvotes}',
                    style: AppType.meta(b).copyWith(fontSize: 12)),
              ],
            ],
          ),
          if (wisdom.tags.isNotEmpty) ...[
            const SizedBox(height: Space.xs),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final tag in wisdom.tags)
                  GlassChip(label: '#$tag', tone: AccentTone.sky),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PledgeCard extends StatelessWidget {
  const _PledgeCard({required this.pledge});

  final AnonymousPledge pledge;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final locale = AppLocalizations.of(context)!.localeName;
    final t = Tone.fromTheme(context, AccentTone.teal);
    final strength = pledge.reactions.length;

    return GlassPanel(
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.13 : 0.18,
      padding:
          const EdgeInsets.fromLTRB(Space.md, Space.sm, Space.md, Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.format_quote_rounded,
              size: 26, color: t.deep.withValues(alpha: 0.6)),
          const SizedBox(height: 2),
          Text(
            pledge.text,
            style: AppType.cardTitle(b).copyWith(fontSize: 20, height: 1.32),
          ),
          const SizedBox(height: Space.sm),
          Row(
            children: [
              Text(pledge.getTimeAgo(locale),
                  style: AppType.meta(b).copyWith(fontSize: 12)),
              const Spacer(),
              if (strength > 0) ...[
                Icon(Icons.volunteer_activism_rounded, size: 14, color: t.deep),
                const SizedBox(width: 5),
                Text(
                  '$strength',
                  style: AppType.meta(b).copyWith(fontSize: 12, color: t.deep),
                ),
              ] else
                Icon(Icons.favorite_border_rounded,
                    size: 14, color: AppType.inkMuted(b)),
            ],
          ),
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
    required this.tone,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final AccentTone tone;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, tone);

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

AccentTone _categoryTone(StoryCategory category) => switch (category) {
      StoryCategory.earlyRecovery => AccentTone.teal,
      StoryCategory.longTerm => AccentTone.sage,
      StoryCategory.familySupport => AccentTone.rose,
      StoryCategory.professionalHelp => AccentTone.sky,
      StoryCategory.spiritual => AccentTone.plum,
      StoryCategory.other => AccentTone.sand,
    };

String _categoryLabel(StoryCategory category, String locale) {
  const en = {
    StoryCategory.earlyRecovery: 'Early Recovery',
    StoryCategory.longTerm: 'Long-term Recovery',
    StoryCategory.familySupport: 'Family Support',
    StoryCategory.professionalHelp: 'Professional Help',
    StoryCategory.spiritual: 'Spiritual Path',
    StoryCategory.other: 'Other',
  };
  const hi = {
    StoryCategory.earlyRecovery: 'शुरुआती रिकवरी',
    StoryCategory.longTerm: 'दीर्घकालिक रिकवरी',
    StoryCategory.familySupport: 'पारिवारिक सहारा',
    StoryCategory.professionalHelp: 'पेशेवर मदद',
    StoryCategory.spiritual: 'आध्यात्मिक मार्ग',
    StoryCategory.other: 'अन्य',
  };
  return (locale == 'hi' ? hi : en)[category]!;
}
