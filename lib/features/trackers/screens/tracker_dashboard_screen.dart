import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/clay_widgets.dart';
import '../models/nicotine_log.dart';
import '../providers/tracker_providers.dart';
import '../../craving/providers/craving_providers.dart';
import '../../journal/widgets/insights_card.dart';
import '../../journal/widgets/journal_tab.dart';
import '../../journal/widgets/mood_trend_card.dart';

/// Trackers — recovery health at a glance.
///
/// Three voices live here: the *recovery* story (streak, money kept, what the
/// body is healing), the *log* (what was avoided today) and the *journal*
/// (how it actually felt). They are split into a segmented control rather than
/// stacked, so none of them buries the others.
class TrackerDashboardScreen extends ConsumerStatefulWidget {
  const TrackerDashboardScreen({super.key});

  @override
  ConsumerState<TrackerDashboardScreen> createState() =>
      _TrackerDashboardScreenState();
}

class _TrackerDashboardScreenState extends ConsumerState<TrackerDashboardScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final hasParentDrawer = Scaffold.maybeOf(context)?.hasDrawer ?? false;

    final body = SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Space.gutter, Space.xs, Space.gutter, 0),
            child: Row(
              children: [
                Builder(
                  builder: (drawerCtx) => GlassIconButton(
                    icon: Icons.menu_rounded,
                    size: 44,
                    iconSize: 21,
                    tooltip: l10n.menuLabel,
                    onTap: () => Scaffold.of(drawerCtx).openDrawer(),
                  ),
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
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Space.gutter, Space.md, Space.gutter, Space.sm),
            child: GlassSegmented<int>(
              selected: _tabController.index,
              fill: GlassSegmentedFill.dark,
              onChanged: (i) {
                _tabController.animateTo(i);
                setState(() {});
              },
              segments: {
                0: l10n.trackerRecovery,
                1: l10n.trackerNicotine,
                2: l10n.tabJournal,
              },
            ),
          ),
          Expanded(
            // Horizontal swipes belong to the app-level tab pager, not to this
            // segmented control: without this the inner view eats the gesture
            // and the user gets stuck on Trackers while the nav bar says
            // otherwise.
            child: RepaintBoundary(
              child: ClipRect(
                child: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    _RecoveryTab(),
                    _NicotineTab(),
                    JournalTab(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    if (hasParentDrawer) return body;
    return Scaffold(
      backgroundColor: Colors.transparent,
      drawer: const SoberlyDrawer(),
      body: body,
    );
  }
}

class _RecoveryTab extends ConsumerWidget {
  const _RecoveryTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    // Real streak and totals from the local DB.
    final recovery = ref.watch(recoveryStatsProvider).valueOrNull;
    final streakDays = recovery?.streakDays ?? 0;
    final moneySaved = recovery?.moneySaved.round() ?? 0;
    final cigsAvoided = recovery?.cigsAvoided ?? 0;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        Space.gutter,
        Space.xs,
        Space.gutter,
        Space.navClearance,
      ),
      children: [
        GlassPanel(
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
                size: 132,
                strokeWidth: 9,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$streakDays',
                      style: AppType.stat(b).copyWith(
                        fontSize: 38,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      l10n.daysCleanLabel(streakDays),
                      style: AppType.meta(b).copyWith(fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Space.md),
              Text(
                l10n.streakClean,
                style: AppType.label(b)
                    .copyWith(color: AppType.inkMuted(b), fontSize: 12),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.streakDays(streakDays),
                textAlign: TextAlign.center,
                style: AppType.section(b).copyWith(fontSize: 19),
              ),
              const SizedBox(height: Space.md),
              Row(
                children: [
                  Expanded(
                    child: StatPill(
                      icon: Icons.currency_rupee_rounded,
                      value: '₹$moneySaved',
                      label: l10n.moneySavedLabel,
                      tone: AccentTone.sand,
                    ),
                  ),
                  const SizedBox(width: Space.xs),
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
        ),
        const SizedBox(height: Space.lg),
        const DailyQuoteCard(),
        const SizedBox(height: Space.lg),
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: Space.sm),
          child: Text(l10n.quickActions, style: AppType.section(b)),
        ),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _ActionTile(
                  icon: Icons.add_chart_rounded,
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
        const SizedBox(height: Space.lg),
        const _CravingTrendCard(),
        const SizedBox(height: Space.lg),
        const _RecoveryProgressSection(),
      ],
    );
  }
}

class _RecoveryProgressSection extends ConsumerWidget {
  const _RecoveryProgressSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final progress = ref.watch(recoveryProgressProvider);
    final triggers = ref.watch(recentTriggersProvider).valueOrNull ?? const [];
    final hoursStr = progress.hoursSaved >= 10
        ? progress.hoursSaved.toStringAsFixed(0)
        : progress.hoursSaved.toStringAsFixed(1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: Space.sm),
          child: Text(l10n.progressSectionTitle, style: AppType.section(b)),
        ),
        Row(
          children: [
            Expanded(
              child: _MiniStat(
                value: '${progress.bestStreakDays}',
                label: l10n.progressBestStreak,
                tone: AccentTone.teal,
              ),
            ),
            const SizedBox(width: Space.xs),
            Expanded(
              child: _MiniStat(
                value: '${progress.totalCleanDays}',
                label: l10n.progressTotalDays,
                tone: AccentTone.sage,
              ),
            ),
            const SizedBox(width: Space.xs),
            Expanded(
              child: _MiniStat(
                value: l10n.progressHoursValue(hoursStr),
                label: l10n.progressTimeSaved,
                tone: AccentTone.sand,
              ),
            ),
          ],
        ),
        const SizedBox(height: Space.sm),
        GlassPanel(
          tier: GlassTier.regular,
          padding: const EdgeInsets.all(Space.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.flag_rounded,
                    size: 18,
                    color: Tone.fromTheme(context, AccentTone.teal).deep,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.progressNextMilestone(progress.nextMilestoneDays),
                      style: AppType.label(b).copyWith(fontSize: 14),
                    ),
                  ),
                  Text(
                    '${progress.currentStreakDays}/${progress.nextMilestoneDays}',
                    style: AppType.meta(b).copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: Radii.chipR,
                child: LinearProgressIndicator(
                  value: progress.milestoneProgress,
                  minHeight: 8,
                  backgroundColor: AppType.ink(b).withValues(alpha: 0.08),
                  valueColor: AlwaysStoppedAnimation(theme.colorScheme.primary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.sm),
        const StreakCalendarCard(),
        const SizedBox(height: Space.sm),
        GlassPanel(
          tier: GlassTier.regular,
          padding: const EdgeInsets.all(Space.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.bolt_rounded,
                    size: 18,
                    color: Tone.fromTheme(context, AccentTone.sand).deep,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.progressTopTriggers,
                    style: AppType.label(b).copyWith(fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(height: Space.xs),
              if (triggers.isEmpty)
                Text(
                  l10n.progressNoTriggers,
                  style: AppType.meta(b),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final entry in triggers.take(6))
                      GlassChip(
                        label: '${entry.key} · ${entry.value}',
                        tone: AccentTone.sand,
                      ),
                  ],
                ),
            ],
          ),
        ),
        const SizedBox(height: Space.sm),
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: Space.xs),
          child: Text(
            l10n.progressRecoveryToolkit,
            style: AppType.label(b).copyWith(fontSize: 14),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: _ActionTile(
                icon: Icons.balance_rounded,
                label: l10n.costBenefitTitle,
                tone: AccentTone.plum,
                onTap: () => context.push('/cost-benefit'),
              ),
            ),
            const SizedBox(width: Space.sm),
            Expanded(
              child: _ActionTile(
                icon: Icons.checklist_rounded,
                label: l10n.actionPlanTitle,
                tone: AccentTone.sage,
                onTap: () => context.push('/action-plan'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CravingTrendCard extends ConsumerWidget {
  const _CravingTrendCard();

  static String _moodEmoji(double? mood) {
    if (mood == null) return '';
    final idx = (mood.round() - 1).clamp(0, 4);
    const emojis = ['😢', '😟', '😐', '🙂', '😄'];
    return ' ${emojis[idx]}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final trendAsync = ref.watch(weeklyCravingTrendProvider);
    final locale = Localizations.localeOf(context).toString();

    return GlassPanel(
      tier: GlassTier.regular,
      padding:
          const EdgeInsets.fromLTRB(Space.md, Space.md, Space.md, Space.sm),
      child: trendAsync.when(
        data: (points) {
          final totalLogs = points.fold<int>(0, (sum, p) => sum + p.count);
          final latestLogged = points.lastWhere(
            (p) => p.count > 0,
            orElse: () => points.last,
          );
          final badgeScore = latestLogged.count > 0
              ? latestLogged.avgIntensity.toStringAsFixed(
                  latestLogged.avgIntensity % 1 == 0 ? 0 : 1,
                )
              : '0';

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.cravingTrendTitle,
                          style: AppType.section(b).copyWith(fontSize: 18),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          totalLogs > 0
                              ? l10n.cravingEntriesWeek(totalLogs)
                              : l10n.cravingTrendSubtitle,
                          style: AppType.meta(b).copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: Space.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: cs.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: cs.primary.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Text(
                      '$badgeScore/10',
                      style: AppType.label(b, weight: FontWeight.w700).copyWith(
                        fontSize: 12,
                        color: cs.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Space.md),
              SizedBox(
                height: 156,
                child: LineChart(
                  LineChartData(
                    minX: 0,
                    maxX: 6,
                    minY: 0,
                    maxY: 10,
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 2.5,
                      getDrawingHorizontalLine: (_) => FlLine(
                        color: AppType.ink(b).withValues(alpha: 0.08),
                        strokeWidth: 1,
                        dashArray: const [4, 4],
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          reservedSize: 24,
                          getTitlesWidget: (value, meta) {
                            final idx = value.toInt();
                            if (idx < 0 || idx >= points.length) {
                              return const SizedBox.shrink();
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                DateFormat.E(locale).format(points[idx].day),
                                style: AppType.meta(b).copyWith(fontSize: 10.5),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    lineTouchData: LineTouchData(
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipColor: (_) => cs.surfaceContainerHighest,
                        getTooltipItems: (spots) => spots.map((spot) {
                          final idx =
                              spot.x.toInt().clamp(0, points.length - 1);
                          final p = points[idx];
                          final val = p.avgIntensity.toStringAsFixed(1);
                          return LineTooltipItem(
                            '$val/10${_moodEmoji(p.avgMood)}',
                            AppType.label(b, weight: FontWeight.w700).copyWith(
                              fontSize: 12,
                              color: cs.onSurface,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        isCurved: true,
                        preventCurveOverShooting: true,
                        color: cs.primary,
                        barWidth: 3,
                        isStrokeCapRound: true,
                        spots: [
                          for (var i = 0; i < points.length; i++)
                            FlSpot(i.toDouble(), points[i].avgIntensity),
                        ],
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, _, __, index) {
                            final hasLogs = points[index].count > 0;
                            return FlDotCirclePainter(
                              radius: hasLogs ? 4.2 : 2.2,
                              color: hasLogs
                                  ? cs.primary
                                  : cs.primary.withValues(alpha: 0.35),
                              strokeWidth: hasLogs ? 2 : 0,
                              strokeColor: cs.surface,
                            );
                          },
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              cs.primary.withValues(alpha: 0.28),
                              cs.primary.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (totalLogs == 0) ...[
                const SizedBox(height: Space.xs),
                Text(
                  l10n.cravingTrendEmptyHint,
                  style: AppType.meta(b).copyWith(fontSize: 11.5),
                ),
              ],
            ],
          );
        },
        loading: () => const Padding(
          padding: EdgeInsets.symmetric(vertical: Space.lg),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (_, __) => Text(l10n.errorChart, style: AppType.meta(b)),
      ),
    );
  }
}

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
            style: AppType.label(b)
                .copyWith(fontSize: 13.5, height: 1.25, color: t.ink),
          ),
        ],
      ),
    );
  }
}

class _NicotineTab extends ConsumerStatefulWidget {
  const _NicotineTab();

  @override
  ConsumerState<_NicotineTab> createState() => _NicotineTabState();
}

class _NicotineTabState extends ConsumerState<_NicotineTab>
    with SingleTickerProviderStateMixin {
  late final TabController _sub;

  @override
  void initState() {
    super.initState();
    _sub = TabController(length: 3, vsync: this);
    _sub.addListener(() {
      if (!_sub.indexIsChanging && mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _sub.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
              Space.gutter, 0, Space.gutter, Space.sm),
          child: GlassSegmented<int>(
            selected: _sub.index,
            height: 42,
            fill: GlassSegmentedFill.dark,
            onChanged: (i) {
              _sub.animateTo(i);
              setState(() {});
            },
            segments: {
              0: l10n.trackerToday,
              1: l10n.trackerWeek,
              2: l10n.trackerHealth,
            },
          ),
        ),
        Expanded(
          child: RepaintBoundary(
            child: ClipRect(
              child: TabBarView(
                controller: _sub,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  _TodayTab(),
                  _WeekTab(),
                  _HealthTimelineTab(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Today
// ---------------------------------------------------------------------------

class _TodayTab extends ConsumerWidget {
  const _TodayTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final todayLogsAsync = ref.watch(todayNicotineLogsProvider);
    final settings = ref.watch(trackerSettingsProvider);
    final controller = ref.read(trackerControllerProvider.notifier);
    final product = settings.defaultProductType;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        Space.gutter,
        Space.xs,
        Space.gutter,
        Space.navClearance,
      ),
      children: [
        GlassPanel(
          tier: GlassTier.regular,
          padding:
              const EdgeInsets.fromLTRB(Space.md, Space.md, Space.md, Space.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.quickAddTitle,
                style: AppType.label(b, weight: FontWeight.w500).copyWith(
                  fontSize: 13,
                  color: AppType.inkMuted(b),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _productLabel(l10n, product),
                style: AppType.section(b).copyWith(fontSize: 24),
              ),
              const SizedBox(height: Space.sm),
              Semantics(
                button: true,
                label: l10n.addOneProduct(_productLabel(l10n, product)),
                child: PressableScale(
                  pressedScale: 0.96,
                  child: Material(
                    type: MaterialType.transparency,
                    child: InkWell(
                      borderRadius: Radii.chipR,
                      onTap: () => controller.quickAddDefault(),
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 46),
                        padding: const EdgeInsets.symmetric(
                            horizontal: Space.md, vertical: 12),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Tone.fromTheme(context, AccentTone.sand).deep,
                              Tone.fromTheme(context, AccentTone.teal).deep,
                            ],
                          ),
                          borderRadius: Radii.chipR,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.30),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Tone.fromTheme(context, AccentTone.teal)
                                  .deep
                                  .withValues(alpha: 0.28),
                              blurRadius: 16,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Text(
                          l10n.addOneProduct(_productLabel(l10n, product)),
                          style: AppType.label(Brightness.light,
                                  weight: FontWeight.w600)
                              .copyWith(color: Colors.white, fontSize: 14.5),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.sm),
        todayLogsAsync.when(
          data: (logs) {
            final totalUnits = logs.fold(0, (sum, l) => sum + l.unitsAvoided);
            final totalMoney = logs.fold(0.0, (sum, l) => sum + l.moneySaved);

            return GlassPanel(
              padding: const EdgeInsets.fromLTRB(
                  Space.md, Space.sm, Space.md, Space.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.statsTitle,
                      style: AppType.section(b).copyWith(fontSize: 18)),
                  const SizedBox(height: Space.xs),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: _StatBlock(
                          label: l10n.avoidedToday,
                          value: '$totalUnits',
                          tone: AccentTone.teal,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 46,
                        color: AppType.ink(b).withValues(alpha: 0.10),
                      ),
                      const SizedBox(width: Space.md),
                      Expanded(
                        child: _StatBlock(
                          label: l10n.savedToday,
                          value: '₹${totalMoney.toStringAsFixed(0)}',
                          tone: AccentTone.coral,
                          valueFirst: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: Space.lg),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, __) => Text(l10n.errorStats, style: AppType.meta(b)),
        ),
        const SizedBox(height: Space.lg),
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: Space.sm),
          child: Text(
            l10n.logProduct(_productLabel(l10n, product)),
            style: AppType.section(b),
          ),
        ),
        const _QuickLogCard(),
        const SizedBox(height: Space.lg),
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: Space.sm),
          child: Text(l10n.todaysLogs, style: AppType.section(b)),
        ),
        todayLogsAsync.when(
          data: (logs) {
            if (logs.isEmpty) {
              return GlassPanel(
                padding: const EdgeInsets.symmetric(
                    vertical: Space.xl, horizontal: Space.lg),
                child: Column(
                  children: [
                    Icon(
                      Icons.smoke_free_rounded,
                      size: 38,
                      color: AppType.inkMuted(b).withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: Space.xs),
                    Text(
                      l10n.noLogsToday,
                      textAlign: TextAlign.center,
                      style: AppType.label(b).copyWith(fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.noLogsHint,
                      textAlign: TextAlign.center,
                      style: AppType.meta(b),
                    ),
                  ],
                ),
              );
            }
            return Column(
              children: [
                for (var i = 0; i < logs.length; i++) ...[
                  if (i > 0) const SizedBox(height: Space.xs),
                  _NicotineLogTile(log: logs[i]),
                ],
              ],
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: Space.lg),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, __) => Text(l10n.errorLogs, style: AppType.meta(b)),
        ),
      ],
    );
  }
}

class _StatBlock extends StatelessWidget {
  const _StatBlock({
    required this.label,
    required this.value,
    required this.tone,
    this.valueFirst = false,
  });

  final String label;
  final String value;
  final AccentTone tone;
  final bool valueFirst;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, tone);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!valueFirst)
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppType.label(b, weight: FontWeight.w500).copyWith(
              fontSize: 12,
              color: AppType.inkMuted(b),
            ),
          ),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppType.stat(b).copyWith(fontSize: 28, color: t.deep),
        ),
        if (valueFirst)
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppType.label(b, weight: FontWeight.w500).copyWith(
              fontSize: 12,
              color: AppType.inkMuted(b),
            ),
          ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat(
      {required this.value, required this.label, required this.tone});

  final String value;
  final String label;
  final AccentTone tone;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, tone);

    return GlassPanel(
      radius: 20,
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.28 : 0.55,
      padding:
          const EdgeInsets.symmetric(horizontal: Space.md, vertical: Space.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value,
              style: AppType.stat(b).copyWith(fontSize: 26, color: t.ink)),
          const SizedBox(height: 1),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppType.meta(b)
                .copyWith(fontSize: 11, color: t.ink.withValues(alpha: 0.75)),
          ),
        ],
      ),
    );
  }
}

class _QuickLogCard extends ConsumerStatefulWidget {
  const _QuickLogCard();

  @override
  ConsumerState<_QuickLogCard> createState() => _QuickLogCardState();
}

class _QuickLogCardState extends ConsumerState<_QuickLogCard> {
  int _units = 1;

  Future<void> _log() async {
    if (_units <= 0) return;
    final l10n = AppLocalizations.of(context)!;
    final product = ref.read(trackerSettingsProvider).defaultProductType;
    final messenger = ScaffoldMessenger.of(context);
    await ref.read(trackerControllerProvider.notifier).addLog(
          productType: product,
          units: _units,
        );

    final state = ref.read(trackerControllerProvider);
    if (state.error != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.couldNotSaveLog(state.error!))),
      );
      return;
    }

    final milestone = state.lastAddedLog?.milestoneReached;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          milestone ??
              l10n.unitsAvoidedToast(_units, _unitLabel(l10n, product)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(trackerSettingsProvider);

    return GlassPanel(
      tier: GlassTier.regular,
      padding: const EdgeInsets.all(Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.productLabel,
              style: AppType.meta(b).copyWith(fontSize: 11.5)),
          const SizedBox(height: Space.xs),
          GlassSegmented<NicotineProductType>(
            selected: settings.defaultProductType,
            height: 42,
            onChanged: (val) => ref
                .read(trackerSettingsProvider.notifier)
                .updateProductType(val),
            segments: {
              NicotineProductType.cigarette: l10n.productCigarette,
              NicotineProductType.vape: l10n.productVape,
              NicotineProductType.pouch: l10n.productPouch,
            },
          ),
          const SizedBox(height: Space.md),
          _UnitsStepper(
            initial: _units,
            onChanged: (units) => setState(() => _units = units),
          ),
          const SizedBox(height: Space.md),
          ClayButton(
            icon: const Icon(Icons.add_rounded, size: 20),
            onPressed: _log,
            variant: ClayButtonVariant.primary,
            size: ClayButtonSize.large,
            isFullWidth: true,
            child: Text(l10n.logAction),
          ),
        ],
      ),
    );
  }
}

/// − / value / + stepper. Beats a free-text field on a phone: no keyboard, no
/// parsing, and the value can never be negative or empty.
class _UnitsStepper extends StatefulWidget {
  const _UnitsStepper({required this.initial, required this.onChanged});

  final int initial;
  final ValueChanged<int> onChanged;

  @override
  State<_UnitsStepper> createState() => _UnitsStepperState();
}

class _UnitsStepperState extends State<_UnitsStepper> {
  late int _value = widget.initial;

  void _set(int next) {
    final clamped = next.clamp(0, 99);
    setState(() => _value = clamped);
    widget.onChanged(clamped);
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        Expanded(
          child: Text(l10n.unitsLabel,
              style: AppType.meta(b).copyWith(fontSize: 11.5)),
        ),
        _StepperButton(
          icon: Icons.remove_rounded,
          semanticLabel: l10n.decreaseUnits,
          onTap: _value > 0 ? () => _set(_value - 1) : null,
        ),
        SizedBox(
          width: 56,
          child: Text(
            '$_value',
            textAlign: TextAlign.center,
            style: AppType.stat(b).copyWith(fontSize: 24),
          ),
        ),
        _StepperButton(
          icon: Icons.add_rounded,
          semanticLabel: l10n.increaseUnits,
          onTap: () => _set(_value + 1),
        ),
      ],
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.semanticLabel,
    this.onTap,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticLabel,
      child: Tooltip(
        message: semanticLabel,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onTap,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white
                    .withValues(alpha: b == Brightness.dark ? 0.08 : 0.55),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: Colors.white
                      .withValues(alpha: b == Brightness.dark ? 0.14 : 0.70),
                  width: 0.9,
                ),
              ),
              child: Icon(
                icon,
                size: 20,
                color: onTap == null
                    ? AppType.inkMuted(b).withValues(alpha: 0.4)
                    : AppType.ink(b),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NicotineLogTile extends StatelessWidget {
  const _NicotineLogTile({required this.log});

  final NicotineLog log;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final time =
        '${log.timestamp.hour.toString().padLeft(2, '0')}:${log.timestamp.minute.toString().padLeft(2, '0')}';
    final t = Tone.fromTheme(context, AccentTone.sage);

    return GlassPanel(
      radius: 20,
      padding:
          const EdgeInsets.symmetric(horizontal: Space.md, vertical: Space.sm),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: t.fill.withValues(alpha: 0.8),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.check_rounded, size: 17, color: t.ink),
          ),
          const SizedBox(width: Space.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${log.unitsAvoided} ${_unitLabel(l10n, log.productType)}',
                  style: AppType.label(b, weight: FontWeight.w600)
                      .copyWith(fontSize: 13.5),
                ),
                if (log.milestoneReached != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      log.milestoneReached!,
                      style:
                          AppType.meta(b).copyWith(fontSize: 11, color: t.ink),
                    ),
                  ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹${log.moneySaved.toStringAsFixed(0)}',
                style: AppType.label(b, weight: FontWeight.w700)
                    .copyWith(fontSize: 13),
              ),
              Text(time, style: AppType.meta(b).copyWith(fontSize: 10.5)),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Week
// ---------------------------------------------------------------------------

class _WeekTab extends ConsumerWidget {
  const _WeekTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final statsAsync = ref.watch(nicotineStatsProvider(StatsPeriod.week));
    final weekLogsAsync = ref.watch(weekNicotineLogsProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        Space.gutter,
        Space.xs,
        Space.gutter,
        Space.navClearance,
      ),
      children: [
        statsAsync.when(
          data: (stats) {
            return Row(
              children: [
                Expanded(
                  child: _MiniStat(
                    value: '${stats.totalUnitsAvoided}',
                    label: l10n.totalAvoided,
                    tone: AccentTone.teal,
                  ),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: _MiniStat(
                    value: '₹${stats.totalMoneySaved.toStringAsFixed(0)}',
                    label: l10n.savedToday,
                    tone: AccentTone.sand,
                  ),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: _MiniStat(
                    value: '${stats.totalLogs}',
                    label: l10n.entriesLabel,
                    tone: AccentTone.sky,
                  ),
                ),
              ],
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: Space.lg),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, __) => Text(l10n.errorStats, style: AppType.meta(b)),
        ),
        const SizedBox(height: Space.sm),
        GlassPanel(
          tier: GlassTier.regular,
          padding:
              const EdgeInsets.fromLTRB(Space.md, Space.md, Space.md, Space.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.weeklyChart,
                  style: AppType.section(b).copyWith(fontSize: 18)),
              const SizedBox(height: Space.xs),
              SizedBox(
                height: 176,
                child: weekLogsAsync.when(
                  data: (logs) {
                    // Stack per product so the bar says *what* was avoided, not
                    // just how much. Order is bottom-up: pouch, vape, cigarette.
                    final byType = {
                      for (final type in NicotineProductType.values)
                        type: List<int>.filled(7, 0),
                    };
                    for (final log in logs) {
                      final idx = (log.timestamp.weekday - 1).clamp(0, 6);
                      byType[log.productType]![idx] += log.unitsAvoided;
                    }
                    final totals = List<int>.generate(
                      7,
                      (i) => NicotineProductType.values.fold(
                        0,
                        (sum, type) => sum + byType[type]![i],
                      ),
                    );
                    final maxVal = totals.reduce((a, c) => a > c ? a : c);
                    final maxY = (maxVal < 4 ? 4 : maxVal + 2).toDouble();
                    final locale = Localizations.localeOf(context).toString();
                    final now = DateTime.now();
                    final monday = DateTime(
                      now.year,
                      now.month,
                      now.day,
                    ).subtract(Duration(days: now.weekday - 1));
                    final dayLabels = [
                      for (var i = 0; i < 7; i++)
                        DateFormat.E(locale)
                            .format(monday.add(Duration(days: i))),
                    ];
                    final stackTones = {
                      NicotineProductType.pouch: AccentTone.sand,
                      NicotineProductType.vape: AccentTone.rose,
                      NicotineProductType.cigarette: AccentTone.teal,
                    };

                    return BarChart(
                      BarChartData(
                        maxY: maxY,
                        alignment: BarChartAlignment.spaceAround,
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        barTouchData: BarTouchData(enabled: false),
                        titlesData: FlTitlesData(
                          leftTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 22,
                              getTitlesWidget: (value, meta) {
                                final i = value.toInt();
                                if (i < 0 || i >= dayLabels.length) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    dayLabels[i],
                                    style:
                                        AppType.meta(b).copyWith(fontSize: 10),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        barGroups: List.generate(7, (i) {
                          var cursor = 0.0;
                          final stacks = <BarChartRodStackItem>[];
                          for (final type in const [
                            NicotineProductType.pouch,
                            NicotineProductType.vape,
                            NicotineProductType.cigarette,
                          ]) {
                            final units = byType[type]![i];
                            if (units <= 0) continue;
                            stacks.add(
                              BarChartRodStackItem(
                                cursor,
                                cursor + units,
                                Tone.fromTheme(context, stackTones[type]!).deep,
                              ),
                            );
                            cursor += units;
                          }
                          return BarChartGroupData(
                            x: i,
                            barRods: [
                              BarChartRodData(
                                toY: cursor,
                                width: 17,
                                borderRadius: BorderRadius.circular(7),
                                rodStackItems: stacks,
                                color: AppType.ink(b).withValues(alpha: 0.05),
                              ),
                            ],
                          );
                        }),
                      ),
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (_, __) => Center(
                    child: Text(l10n.errorChart, style: AppType.meta(b)),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.lg),
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: Space.sm),
          child: Text(l10n.byProduct, style: AppType.section(b)),
        ),
        statsAsync.when(
          data: (stats) {
            final entries = <Widget>[];
            final labels = {
              NicotineProductType.cigarette: l10n.productsCigarettes,
              NicotineProductType.vape: l10n.productsVape,
              NicotineProductType.pouch: l10n.productsPouches,
            };
            final tones = {
              NicotineProductType.cigarette: AccentTone.sand,
              NicotineProductType.vape: AccentTone.sky,
              NicotineProductType.pouch: AccentTone.rose,
            };
            for (final type in NicotineProductType.values) {
              final value = stats.byType[type];
              if (value == null) continue;
              if (entries.isNotEmpty) {
                entries.add(const SizedBox(width: Space.sm));
              }
              entries.add(
                Expanded(
                  child: _ProductStatCard(
                    label: labels[type]!,
                    value: '$value',
                    tone: tones[type]!,
                  ),
                ),
              );
            }
            if (entries.isEmpty) {
              return Text(l10n.noLogsToday, style: AppType.meta(b));
            }
            return Row(children: entries);
          },
          loading: () => const SizedBox.shrink(),
          error: (_, __) => const SizedBox.shrink(),
        ),
        const SizedBox(height: Space.lg),
        const MoodTrendCard(),
        const SizedBox(height: Space.lg),
        const InsightsCard(),
      ],
    );
  }
}

class _ProductStatCard extends StatelessWidget {
  const _ProductStatCard({
    required this.label,
    required this.value,
    required this.tone,
  });

  final String label;
  final String value;
  final AccentTone tone;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, tone);

    return GlassPanel(
      radius: 20,
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.26 : 0.50,
      padding:
          const EdgeInsets.symmetric(vertical: Space.sm, horizontal: Space.xs),
      child: Column(
        children: [
          Text(value,
              style: AppType.stat(b).copyWith(fontSize: 24, color: t.ink)),
          const SizedBox(height: 1),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppType.meta(b)
                .copyWith(fontSize: 11, color: t.ink.withValues(alpha: 0.8)),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Health
// ---------------------------------------------------------------------------

class _HealthTimelineTab extends ConsumerWidget {
  const _HealthTimelineTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    final recovery = ref.watch(recoveryStatsProvider).valueOrNull;
    final elapsed = recovery?.elapsed ?? Duration.zero;
    // Same counter as Home, so the two screens never disagree about how long
    // the streak is (elapsed.inDays rounds a 23-hour streak down to 0).
    final streakDays = recovery?.streakDays ?? 0;
    final milestones = HealthMilestone.defaultMilestones();
    final nextIndex = milestones.indexWhere((m) => elapsed < m.timeElapsed);

    // Progress is measured toward the *next* milestone. Measuring against the
    // 1-year mark would leave a 14-day user staring at a 4% ring — accurate but
    // demoralising, and it says nothing about what happens next.
    final double progress;
    if (nextIndex < 0) {
      progress = 1;
    } else {
      final prev = nextIndex == 0
          ? Duration.zero
          : milestones[nextIndex - 1].timeElapsed;
      final target = milestones[nextIndex].timeElapsed;
      final span = (target - prev).inMilliseconds;
      progress = span <= 0
          ? 0
          : ((elapsed - prev).inMilliseconds / span).clamp(0.0, 1.0);
    }
    final percent = (progress * 100).round();

    final nextTitle = nextIndex < 0
        ? _milestoneTitle(l10n, milestones.length - 1)
        : _milestoneTitle(l10n, nextIndex);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        Space.gutter,
        Space.xs,
        Space.gutter,
        Space.navClearance,
      ),
      children: [
        GlassPanel(
          radius: Radii.panel,
          tier: GlassTier.thick,
          padding:
              const EdgeInsets.fromLTRB(Space.lg, Space.xl, Space.lg, Space.lg),
          child: Column(
            children: [
              ClayProgressRing(
                progress: progress,
                size: 132,
                strokeWidth: 9,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$percent%',
                      style: AppType.stat(b).copyWith(
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      l10n.healthProgress,
                      textAlign: TextAlign.center,
                      style: AppType.meta(b).copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Space.md),
              Text(
                l10n.daysSmokeFree(streakDays),
                textAlign: TextAlign.center,
                style: AppType.section(b).copyWith(fontSize: 19),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.nextMilestone(nextTitle),
                textAlign: TextAlign.center,
                style: AppType.meta(b).copyWith(fontSize: 11.5),
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.lg),
        Wrap(
          spacing: Space.xs,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l10n.milestones, style: AppType.section(b)),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 14,
                  color: AppType.inkMuted(b),
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    l10n.whoTimelineNote,
                    style: AppType.meta(b).copyWith(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: Space.sm),
        for (var i = 0; i < milestones.length; i++)
          _MilestoneRow(
            milestone: milestones[i],
            title: _milestoneTitle(l10n, i),
            description: _milestoneDescription(l10n, i),
            index: i,
            reached: elapsed >= milestones[i].timeElapsed,
            isNext: i == nextIndex,
            isLast: i == milestones.length - 1,
          ),
      ],
    );
  }
}

String _milestoneTitle(AppLocalizations l10n, int index) => switch (index) {
      0 => l10n.milestone20mTitle,
      1 => l10n.milestone8hTitle,
      2 => l10n.milestone24hTitle,
      3 => l10n.milestone48hTitle,
      4 => l10n.milestone72hTitle,
      5 => l10n.milestone2wTitle,
      6 => l10n.milestone1mTitle,
      _ => l10n.milestone1yTitle,
    };

String _milestoneDescription(AppLocalizations l10n, int index) =>
    switch (index) {
      0 => l10n.milestone20mDesc,
      1 => l10n.milestone8hDesc,
      2 => l10n.milestone24hDesc,
      3 => l10n.milestone48hDesc,
      4 => l10n.milestone72hDesc,
      5 => l10n.milestone2wDesc,
      6 => l10n.milestone1mDesc,
      _ => l10n.milestone1yDesc,
    };

class _MilestoneRow extends StatelessWidget {
  const _MilestoneRow({
    required this.milestone,
    required this.title,
    required this.description,
    required this.index,
    required this.reached,
    required this.isNext,
    required this.isLast,
  });

  final HealthMilestone milestone;
  final String title;
  final String description;
  final int index;
  final bool reached;
  final bool isNext;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final tone = [
      AccentTone.rose,
      AccentTone.sky,
      AccentTone.coral,
      AccentTone.sage,
      AccentTone.teal,
      AccentTone.plum,
      AccentTone.sand,
      AccentTone.sage,
    ][index % 8];
    final t = Tone.fromTheme(context, tone);

    final status = reached
        ? l10n.completedLabel
        : (isNext ? l10n.inProgressLabel : l10n.lockedLabel);
    final statusColor =
        reached ? t.deep : (isNext ? t.ink : AppType.inkMuted(b));
    final dim = !reached && !isNext;

    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Rail: dot plus the line joining it to the next milestone.
          SizedBox(
            width: 34,
            child: Column(
              children: [
                const SizedBox(height: Space.sm),
                AnimatedContainer(
                  duration: reduceMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 240),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: reached
                        ? t.deep
                        : Colors.white.withValues(
                            alpha: b == Brightness.dark ? 0.08 : 0.55),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: reached
                          ? t.deep
                          : Colors.white.withValues(
                              alpha: b == Brightness.dark ? 0.16 : 0.75),
                      width: 1.2,
                    ),
                  ),
                  child: Icon(
                    reached
                        ? Icons.check_rounded
                        : (isNext ? milestone.icon : Icons.lock_rounded),
                    size: 12,
                    color: reached
                        ? Colors.white
                        : (isNext ? t.ink : AppType.inkMuted(b)),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.4,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: AppType.ink(b).withValues(alpha: 0.10),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: Space.xs),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: Space.xs),
              child: GlassPanel(
                radius: 20,
                tint: dim ? null : t.fill,
                tintOpacity: reached ? 0.20 : (isNext ? 0.40 : 0),
                border: !dim,
                padding: const EdgeInsets.fromLTRB(
                    Space.md, Space.sm, Space.md, Space.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: AppType.label(
                              b,
                              weight: FontWeight.w600,
                            ).copyWith(
                              fontSize: 14,
                              color: dim ? AppType.inkMuted(b) : AppType.ink(b),
                            ),
                          ),
                        ),
                        const SizedBox(width: Space.xs),
                        Text(
                          status,
                          style: AppType.meta(b).copyWith(
                            fontSize: 12,
                            color: statusColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      description,
                      style: AppType.meta(b).copyWith(
                        fontSize: 12.5,
                        height: 1.35,
                        color: dim ? AppType.inkMuted(b) : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared helpers
// ---------------------------------------------------------------------------

String _productLabel(AppLocalizations l10n, NicotineProductType type) =>
    switch (type) {
      NicotineProductType.cigarette => l10n.productCigarette,
      NicotineProductType.vape => l10n.productVape,
      NicotineProductType.pouch => l10n.productPouch,
    };

String _unitLabel(AppLocalizations l10n, NicotineProductType type) =>
    switch (type) {
      NicotineProductType.cigarette => l10n.unitSticks,
      NicotineProductType.vape => l10n.unitPuffs,
      NicotineProductType.pouch => l10n.unitPouches,
    };
