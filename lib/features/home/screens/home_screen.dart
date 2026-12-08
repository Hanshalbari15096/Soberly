import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/theme/design.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../core/prefs.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../action_plan/widgets/action_plan_card.dart';
import '../../library/library.dart';
import '../../mitr/mitr.dart';
import '../../onboarding/screens/persona_screen.dart';
import '../../trackers/trackers.dart';
import '../providers.dart';
import '../widgets/recommendation_card.dart';
import '../widgets/streak_bear_mascot.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _jumpFadeController;
  late final ProviderSubscription<int> _tabSub;
  bool _syncingFromPager = false;

  static const List<Widget> _screens = [
    _KeepAlivePage(child: _HomeTab()),
    _KeepAlivePage(child: TrackerDashboardScreen()),
    _KeepAlivePage(child: LibraryScreen()),
    _KeepAlivePage(child: ChatScreen()),
  ];

  static const List<IconData> _icons = [
    Icons.home_rounded,
    Icons.insights_rounded,
    Icons.menu_book_rounded,
    Icons.psychology_rounded,
  ];

  @override
  void initState() {
    super.initState();
    final initial = ref.read(homeTabIndexProvider);
    _pageController = PageController(initialPage: initial);
    _jumpFadeController = AnimationController(
      vsync: this,
      value: 1.0,
      duration: const Duration(milliseconds: 160),
    );
    // Keep the PageView in sync when a child screen switches tabs
    // (e.g. "Chat with Mitr" button jumps to the Mitr tab).
    _tabSub = ref.listenManual<int>(homeTabIndexProvider, (previous, next) {
      if (_syncingFromPager || !_pageController.hasClients) return;
      final current =
          _pageController.page?.round() ?? _pageController.initialPage;
      if (current != next) {
        final reduceMotion =
            mounted && (MediaQuery.maybeDisableAnimationsOf(context) ?? false);
        if (reduceMotion) {
          _pageController.jumpToPage(next);
        } else if ((current - next).abs() > 1) {
          _pageController.jumpToPage(next);
          _jumpFadeController.forward(from: 0.45);
        } else {
          _pageController.animateToPage(
            next,
            duration: const Duration(milliseconds: 210),
            curve: Curves.easeOutCubic,
          );
        }
      }
    });
  }

  @override
  void dispose() {
    _tabSub.close();
    _jumpFadeController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  DateTime? _lastBackPress;

  void _onTabTap(int index) {
    ref.read(homeTabIndexProvider.notifier).state = index;
  }

  Future<void> _handleBack() async {
    final current = ref.read(homeTabIndexProvider);
    if (current != 0) {
      _onTabTap(0);
      return;
    }
    final now = DateTime.now();
    if (_lastBackPress == null ||
        now.difference(_lastBackPress!) > const Duration(seconds: 2)) {
      _lastBackPress = now;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.pressBackToExit),
            duration: const Duration(seconds: 2),
          ),
        );
      }
      return;
    }
    await SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _handleBack();
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        drawer: const SoberlyDrawer(),
        body: FadeTransition(
          opacity: _jumpFadeController,
          child: PageView.builder(
            controller: _pageController,
            clipBehavior: Clip.hardEdge,
            physics: const _ResponsivePagePhysics(
              parent: ClampingScrollPhysics(),
            ),
            onPageChanged: (next) {
              if (ref.read(homeTabIndexProvider) != next) {
                _syncingFromPager = true;
                ref.read(homeTabIndexProvider.notifier).state = next;
                _syncingFromPager = false;
              }
            },
            itemCount: _screens.length,
            itemBuilder: (context, pageIndex) => _PageTransitionSlot(
              controller: _pageController,
              index: pageIndex,
              child: _screens[pageIndex],
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          minimum: const EdgeInsets.only(bottom: 10),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            child: Consumer(
              builder: (context, ref, _) {
                final index = ref.watch(homeTabIndexProvider);
                return GlassNavBar(
                  icons: _icons,
                  index: index,
                  onSelected: _onTabTap,
                  sosLabel: l10n.sosShort,
                  onSos: () => context.push('/sos'),
                  semanticLabels: [
                    l10n.tabHome,
                    l10n.tabTrackers,
                    l10n.tabLibrary,
                    l10n.tabMitr,
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Fades outgoing/incoming pages cleanly during horizontal swipes so text from
/// neighbouring transparent screens never overlaps or ghosts across the switch.
class _PageTransitionSlot extends StatelessWidget {
  const _PageTransitionSlot({
    required this.controller,
    required this.index,
    required this.child,
  });

  final PageController controller;
  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion) return child;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, slotChild) {
        final hasDimensions =
            controller.hasClients && controller.position.hasContentDimensions;
        final currentPage = hasDimensions
            ? (controller.page ?? controller.initialPage.toDouble())
            : controller.initialPage.toDouble();
        final delta = (currentPage - index).abs().clamp(0.0, 1.0);
        if (delta == 0.0) return slotChild!;
        final opacity = (1.0 - delta * 1.45).clamp(0.0, 1.0);
        return IgnorePointer(
          ignoring: delta > 0.35,
          child: Opacity(
            opacity: opacity,
            alwaysIncludeSemantics: false,
            child: slotChild,
          ),
        );
      },
      child: child,
    );
  }
}

class _KeepAlivePage extends StatefulWidget {
  const _KeepAlivePage({required this.child});

  final Widget child;

  @override
  State<_KeepAlivePage> createState() => _KeepAlivePageState();
}

class _KeepAlivePageState extends State<_KeepAlivePage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ClipRect(
      child: RepaintBoundary(
        child: widget.child,
      ),
    );
  }
}

class _ResponsivePagePhysics extends PageScrollPhysics {
  const _ResponsivePagePhysics({super.parent});

  @override
  _ResponsivePagePhysics applyTo(ScrollPhysics? ancestor) =>
      _ResponsivePagePhysics(parent: buildParent(ancestor));

  @override
  double get minFlingDistance => 14.0;

  @override
  double get minFlingVelocity => 200.0;

  @override
  SpringDescription get spring =>
      const SpringDescription(mass: 0.7, stiffness: 210.0, damping: 28.0);
}

/// Time-of-day greeting. English and Hindi both come from the ARB files.
String _greeting(AppLocalizations l10n) {
  final hour = DateTime.now().hour;
  if (hour < 12) return l10n.homeGreetingMorning;
  if (hour < 17) return l10n.homeGreetingAfternoon;
  return l10n.homeGreetingEvening;
}

class _HomeTab extends ConsumerWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    // Real values from the local DB; zeros until the first query resolves.
    final recovery = ref.watch(recoveryStatsProvider).valueOrNull;
    final streakDays = recovery?.streakDays ?? 0;
    final moneySaved = recovery?.moneySaved.round() ?? 0;
    final cigsAvoided = recovery?.cigsAvoided ?? 0;

    final locale = Localizations.localeOf(context).toString();
    final dateLabel = DateFormat.MMMMEEEEd(locale).format(DateTime.now());
    final money = NumberFormat.decimalPattern(locale).format(moneySaved);
    final persona = ref.watch(selectedPersonaProvider);

    final heroCard = GlassPanel(
      radius: Radii.panel,
      tier: GlassTier.thick,
      padding:
          const EdgeInsets.fromLTRB(Space.lg, Space.xl, Space.lg, Space.lg),
      child: Column(
        children: [
          ClayProgressRing(
            progress: streakDays == 0
                ? 0.02
                : ((streakDays % 30) / 30).clamp(0.04, 1.0),
            size: 136,
            strokeWidth: 9,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CountUpText(
                  value: streakDays,
                  builder: (context, value) => Text(
                    '${value.toInt()}',
                    style: AppType.stat(b).copyWith(
                      fontSize: 38,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(
                  l10n.daysCleanLabel(streakDays),
                  style: AppType.meta(b).copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.md),
          _LabelledDivider(
            label: '${l10n.homeStreakLabel}: ${l10n.streakDays(streakDays)}',
          ),
          const SizedBox(height: Space.md),
          Row(
            children: [
              Expanded(
                child: StatPill(
                  icon: Icons.currency_rupee_rounded,
                  value: '₹$money',
                  label: l10n.moneySavedLabel,
                  tone: AccentTone.sand,
                ),
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: StatPill(
                  icon: Icons.smoke_free_rounded,
                  value: '$cigsAvoided',
                  label: l10n.cigsAvoidedLabel,
                  tone: AccentTone.teal,
                ),
              ),
            ],
          ),
        ],
      ),
    );

    final quickActionsSection = <Widget>[
      Padding(
        padding: const EdgeInsets.only(left: 2, bottom: Space.md),
        child: Text(l10n.quickActions, style: AppType.section(b)),
      ),
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _ActionTile(
                icon: Icons.warning_amber_rounded,
                label: l10n.logCraving,
                tone: AccentTone.sand,
                onTap: () => context.push('/craving/log'),
              ),
            ),
            const SizedBox(width: Space.sm),
            Expanded(
              child: _ActionTile(
                icon: Icons.air_rounded,
                label: l10n.copingExercise,
                tone: AccentTone.sky,
                onTap: () => context.push('/coping'),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: Space.sm),
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _ActionTile(
                icon: Icons.groups_rounded,
                label: l10n.communityTitle,
                tone: AccentTone.rose,
                onTap: () => context.push('/community'),
              ),
            ),
            const SizedBox(width: Space.sm),
            Expanded(
              child: _ActionTile(
                icon: Icons.assignment_rounded,
                label: l10n.startAssessment,
                tone: AccentTone.plum,
                onTap: () => context.push('/assessment'),
              ),
            ),
          ],
        ),
      ),
    ];

    final careSection = <Widget>[
      Padding(
        padding: const EdgeInsets.only(left: 2, bottom: Space.sm),
        child: Text(l10n.homeManageTitle, style: AppType.section(b)),
      ),
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _ManageTile(
                icon: Icons.local_hospital_rounded,
                label: l10n.centresTitle,
                onTap: () => context.push('/centres'),
              ),
            ),
            const SizedBox(width: Space.sm),
            Expanded(
              child: _ManageTile(
                icon: Icons.shield_rounded,
                label: l10n.riskCheck,
                onTap: () => context.push('/risk'),
              ),
            ),
          ],
        ),
      ),
    ];

    final orderedSections = switch (persona) {
      Persona.supporter => <Widget>[
          const RecommendationCard(),
          const SizedBox(height: Space.lg),
          ...careSection,
          const SizedBox(height: Space.xl),
          const DailyQuoteCard(),
          const SizedBox(height: Space.lg),
          ...quickActionsSection,
          const ActionPlanCard(),
          const SizedBox(height: Space.xl),
          heroCard,
          const SizedBox(height: Space.md),
          const StreakCalendarCard(),
          const SizedBox(height: Space.md),
          const _DayOneCard(),
        ],
      Persona.awareness => <Widget>[
          const RecommendationCard(),
          const SizedBox(height: Space.lg),
          const DailyQuoteCard(),
          const SizedBox(height: Space.lg),
          ...quickActionsSection,
          const ActionPlanCard(),
          ...careSection,
          const SizedBox(height: Space.xl),
          heroCard,
          const SizedBox(height: Space.md),
          const StreakCalendarCard(),
          const SizedBox(height: Space.md),
          const _DayOneCard(),
        ],
      _ => <Widget>[
          heroCard,
          const SizedBox(height: Space.lg),
          const RecommendationCard(),
          const SizedBox(height: Space.lg),
          const DailyQuoteCard(),
          const SizedBox(height: Space.xl),
          ...quickActionsSection,
          const ActionPlanCard(),
          ...careSection,
          const SizedBox(height: Space.xl),
          const StreakCalendarCard(),
          const SizedBox(height: Space.md),
          const _DayOneCard(),
          const SizedBox(height: Space.md),
          const _PushupChallengeCard(),
        ],
    };

    return SafeArea(
      bottom: false,
      child: ListView(
        cacheExtent: 640,
        padding: const EdgeInsets.fromLTRB(
          Space.gutter,
          Space.xs,
          Space.gutter,
          Space.navClearance,
        ),
        children: [
          const _HomeHeader(),
          const SizedBox(height: Space.lg),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_greeting(l10n), style: AppType.greeting(b)),
                    const SizedBox(height: 2),
                    Text(dateLabel, style: AppType.meta(b)),
                  ],
                ),
              ),
              const SizedBox(width: Space.sm),
              StreakBearMascot(streakDays: streakDays),
            ],
          ),
          const SizedBox(height: Space.lg),
          ...orderedSections,
        ],
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        GlassIconButton(
          icon: Icons.menu_rounded,
          size: 44,
          iconSize: 21,
          tooltip: l10n.menuLabel,
          onTap: () => Scaffold.of(context).openDrawer(),
        ),
        const SizedBox(width: Space.xs),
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

/// Divider with a label riding on it — "Streak: 14 Days".
class _LabelledDivider extends StatelessWidget {
  const _LabelledDivider({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final line = AppType.ink(b).withValues(alpha: 0.12);
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: line)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.sm),
          child: Text(label, style: AppType.meta(b).copyWith(fontSize: 12)),
        ),
        Expanded(child: Container(height: 1, color: line)),
      ],
    );
  }
}

/// Small inset glass pill used inside the hero card.

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.tone,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final AccentTone tone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, tone);

    return GlassPanel(
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.50 : 0.78,
      radius: 22,
      padding:
          const EdgeInsets.symmetric(vertical: Space.md, horizontal: Space.sm),
      onTap: onTap,
      semanticLabel: label,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: t.ink),
          const SizedBox(height: Space.xs),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppType.label(b).copyWith(
              fontSize: 13.5,
              height: 1.25,
              color: t.ink,
            ),
          ),
        ],
      ),
    );
  }
}

class _ManageTile extends StatelessWidget {
  const _ManageTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, AccentTone.teal);
    return GlassPanel(
      radius: 20,
      tier: GlassTier.thin,
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.30 : 0.45,
      padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: 14),
      onTap: onTap,
      semanticLabel: label,
      child: Row(
        children: [
          Icon(icon, size: 18, color: t.ink),
          const SizedBox(width: Space.xs),
          Expanded(
            child: Text(
              label,
              style: AppType.label(b, weight: FontWeight.w500).copyWith(
                fontSize: 13,
                height: 1.25,
                color: t.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayOneCard extends StatelessWidget {
  const _DayOneCard();

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final sand = Tone.fromTheme(context, AccentTone.sand);
    final teal = Tone.fromTheme(context, AccentTone.teal);

    return GlassPanel(
      onTap: () => context.push('/day-one'),
      padding: const EdgeInsets.all(Space.md),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [sand.deep, teal.deep],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.wb_sunny_rounded,
                size: 21, color: Colors.white),
          ),
          const SizedBox(width: Space.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.dayOneTitle,
                    style: AppType.label(b).copyWith(fontSize: 14.5)),
                const SizedBox(height: 2),
                Text(
                  l10n.dayOneSubtitle,
                  style: AppType.meta(b).copyWith(height: 1.35),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: AppType.ink(b).withValues(alpha: 0.35),
          ),
        ],
      ),
    );
  }
}

class _PushupChallengeCard extends ConsumerStatefulWidget {
  const _PushupChallengeCard();

  @override
  ConsumerState<_PushupChallengeCard> createState() =>
      _PushupChallengeCardState();
}

class _PushupChallengeCardState extends ConsumerState<_PushupChallengeCard> {
  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final prefs = ref.watch(sharedPreferencesProvider);
    final count = prefs.getInt(PrefKeys.pushupCount) ?? 0;
    final t = Tone.fromTheme(context, AccentTone.coral);

    return GlassPanel(
      tint: t.fill,
      tintOpacity: 0.28,
      padding: const EdgeInsets.all(Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.fitness_center_rounded, size: 17, color: t.ink),
              const SizedBox(width: Space.xs),
              Text(
                l10n.pushupTitle,
                style: AppType.label(b).copyWith(fontSize: 14.5, color: t.ink),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.pushupSubtitle(count),
            style: AppType.meta(b).copyWith(height: 1.35),
          ),
          const SizedBox(height: Space.sm),
          ClayButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: () {
              final newCount = count + 10;
              prefs.setInt(PrefKeys.pushupCount, newCount);
              setState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.pushupDone(newCount)),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            isFullWidth: true,
            size: ClayButtonSize.small,
            child: Text(l10n.pushupCta),
          ),
        ],
      ),
    );
  }
}
