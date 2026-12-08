import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../app/theme/design.dart';
import '../../../core/db/database.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/clay_widgets.dart';
import '../providers/action_plan_providers.dart';

/// The Action Plan: today's goals, if–then rules, an optional
/// clinician-supported list and the milestones the user has pledged to.
///
/// Everything is stored in the local drift file and works with no network.
/// The screen is deliberately a record of the user's own decisions — it never
/// suggests a diagnosis, a dose or a treatment.
class ActionPlanScreen extends ConsumerStatefulWidget {
  const ActionPlanScreen({super.key});

  @override
  ConsumerState<ActionPlanScreen> createState() => _ActionPlanScreenState();
}

class _ActionPlanScreenState extends ConsumerState<ActionPlanScreen> {
  @override
  void initState() {
    super.initState();
    // Goals are daily; an item ticked yesterday should be open again today.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(actionPlanControllerProvider).resetStaleGoals();
    });
  }

  Future<void> _openEditor(_EditorMode mode) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ItemEditorSheet(mode: mode),
    );
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final groups = ref.watch(actionPlanGroupsProvider);
    final pledge = ref.watch(latestPledgeProvider).valueOrNull;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            Space.gutter,
            Space.xs,
            Space.gutter,
            Space.xxl,
          ),
          children: [
            Row(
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
                  child: Text(
                    l10n.actionPlanTitle,
                    style: AppType.screenTitle(b),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.sm),
            Text(
              l10n.actionPlanSubtitle,
              style: AppType.bodyMuted(b).copyWith(height: 1.5),
            ),
            const SizedBox(height: Space.lg),
            if (groups.total > 0) ...[
              GlassPanel(
                tier: GlassTier.thin,
                padding: const EdgeInsets.fromLTRB(
                  Space.md,
                  Space.sm,
                  Space.md,
                  Space.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.checklist_rounded,
                          size: 18,
                          color: Tone.fromTheme(context, AccentTone.teal).deep,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.actionPlanProgress(groups.done, groups.total),
                          style: AppType.label(b),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: Radii.chipR,
                      child: LinearProgressIndicator(
                        value:
                            groups.total == 0 ? 0 : groups.done / groups.total,
                        minHeight: 8,
                        backgroundColor: AppType.ink(b).withValues(alpha: 0.08),
                        valueColor: AlwaysStoppedAnimation(
                          Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Space.lg),
            ],
            _SectionHeading(
              title: l10n.actionPlanGoals,
              count: groups.goals.length,
              onAdd: () => _openEditor(_EditorMode.goal),
              addLabel: l10n.actionPlanAddGoal,
            ),
            if (groups.goals.isEmpty)
              _EmptyHint(text: l10n.actionPlanEmptyGoals)
            else
              for (final goal in groups.goals)
                Padding(
                  padding: const EdgeInsets.only(bottom: Space.xs),
                  child: _GoalTile(goal: goal),
                ),
            const SizedBox(height: Space.lg),
            _SectionHeading(
              title: l10n.actionPlanRules,
              count: groups.rules.length,
              onAdd: () => _openEditor(_EditorMode.rule),
              addLabel: l10n.actionPlanAddRule,
            ),
            if (groups.rules.isEmpty)
              _EmptyHint(text: l10n.actionPlanEmptyRules)
            else
              for (final rule in groups.rules)
                Padding(
                  padding: const EdgeInsets.only(bottom: Space.xs),
                  child: _RuleCard(rule: rule),
                ),
            const SizedBox(height: Space.lg),
            _SectionHeading(
              title: l10n.actionPlanClinician,
              count: groups.clinician.length,
              onAdd: () => _openEditor(_EditorMode.clinician),
              addLabel: l10n.actionPlanAddClinicianItem,
            ),
            if (groups.clinician.isEmpty)
              _EmptyHint(text: l10n.actionPlanEmptyClinician)
            else
              for (final item in groups.clinician)
                Padding(
                  padding: const EdgeInsets.only(bottom: Space.xs),
                  child: _ClinicianCard(item: item),
                ),
            const SizedBox(height: Space.lg),
            _SectionHeading(title: l10n.actionPlanMilestones),
            if (groups.milestones.isEmpty && pledge == null)
              _EmptyHint(text: l10n.actionPlanEmptyMilestones)
            else ...[
              if (pledge != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: Space.xs),
                  child: GlassPanel(
                    tier: GlassTier.regular,
                    tint: Tone.fromTheme(context, AccentTone.sand).fill,
                    tintOpacity: 0.45,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.format_quote_rounded,
                              size: 16,
                              color:
                                  Tone.fromTheme(context, AccentTone.sand).ink,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              l10n.actionPlanLinkedPledge.toUpperCase(),
                              style: AppType.meta(b).copyWith(
                                fontSize: 10.5,
                                letterSpacing: 0.8,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Space.xs),
                        Text(pledge.pledgeText, style: AppType.body(b)),
                        const SizedBox(height: 6),
                        Text(
                          l10n.actionPlanPledgeDate(
                            DateFormat.yMMMd(
                              Localizations.localeOf(context).toString(),
                            ).format(pledge.createdAt),
                          ),
                          style: AppType.meta(b).copyWith(fontSize: 11.5),
                        ),
                      ],
                    ),
                  ),
                ),
              for (final item in groups.milestones)
                Padding(
                  padding: const EdgeInsets.only(bottom: Space.xs),
                  child: _GoalTile(goal: item, isMilestone: true),
                ),
            ],
            const SizedBox(height: Space.xl),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 15,
                  color: AppType.inkMuted(b),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.actionPlanNonClinical,
                    style: AppType.meta(b).copyWith(height: 1.5),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    this.count,
    this.onAdd,
    this.addLabel,
  });

  final String title;
  final int? count;
  final VoidCallback? onAdd;
  final String? addLabel;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Text(title, style: AppType.section(b).copyWith(fontSize: 18)),
                if (count != null && count! > 0) ...[
                  const SizedBox(width: 6),
                  Text(
                    '$count',
                    style: AppType.meta(b).copyWith(fontSize: 12),
                  ),
                ],
              ],
            ),
          ),
          if (onAdd != null && addLabel != null)
            GlassPillButton(
              label: addLabel!,
              icon: Icons.add_rounded,
              onTap: onAdd,
            ),
        ],
      ),
    );
  }
}

class _EmptyHint extends StatelessWidget {
  const _EmptyHint({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.xs),
      child: Text(
        text,
        style: AppType.meta(b).copyWith(height: 1.5, fontSize: 12.5),
      ),
    );
  }
}

class _GoalTile extends ConsumerWidget {
  const _GoalTile({required this.goal, this.isMilestone = false});

  final ActionPlanItem goal;
  final bool isMilestone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final done = goal.isDone;

    return GlassPanel(
      tier: GlassTier.thin,
      padding: const EdgeInsets.fromLTRB(10, 6, 6, 6),
      child: Row(
        children: [
          Semantics(
            button: true,
            checked: done,
            label: goal.title,
            child: InkResponse(
              radius: 22,
              onTap: isMilestone
                  ? null
                  : () => ref
                      .read(actionPlanControllerProvider)
                      .setDone(goal, !done),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: done
                        ? Theme.of(context).colorScheme.primary
                        : Colors.transparent,
                    border: Border.all(
                      color: done
                          ? Theme.of(context).colorScheme.primary
                          : AppType.inkMuted(b).withValues(alpha: 0.5),
                      width: 1.4,
                    ),
                  ),
                  child: done
                      ? const Icon(Icons.check_rounded,
                          size: 15, color: Colors.white)
                      : null,
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                goal.title,
                style: AppType.body(b).copyWith(
                  decoration: done ? TextDecoration.lineThrough : null,
                  color: done ? AppType.inkMuted(b) : AppType.ink(b),
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, size: 18),
            color: AppType.inkMuted(b),
            tooltip: l10n.actionPlanDelete,
            onPressed: () =>
                ref.read(actionPlanControllerProvider).deleteItem(goal.id),
          ),
        ],
      ),
    );
  }
}

class _RuleCard extends ConsumerWidget {
  const _RuleCard({required this.rule});

  final ActionPlanItem rule;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final tone = Tone.fromTheme(context, AccentTone.sky);

    return GlassPanel(
      tier: GlassTier.regular,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: tone.fill,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(Icons.alt_route_rounded, size: 18, color: tone.ink),
          ),
          const SizedBox(width: Space.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rule.triggerText ?? rule.title,
                  style: AppType.body(b).copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 3),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '→ ',
                      style: AppType.body(b).copyWith(color: tone.ink),
                    ),
                    Expanded(
                      child: Text(
                        rule.responseText ?? '',
                        style: AppType.bodyMuted(b).copyWith(height: 1.4),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, size: 18),
            color: AppType.inkMuted(b),
            tooltip: l10n.actionPlanDelete,
            onPressed: () =>
                ref.read(actionPlanControllerProvider).deleteItem(rule.id),
          ),
        ],
      ),
    );
  }
}

class _ClinicianCard extends ConsumerWidget {
  const _ClinicianCard({required this.item});

  final ActionPlanItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final tone = Tone.fromTheme(context, AccentTone.plum);

    return GlassPanel(
      tier: GlassTier.regular,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: tone.fill,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              _clinicianIcon(item.kind),
              size: 18,
              color: tone.ink,
            ),
          ),
          const SizedBox(width: Space.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style:
                        AppType.body(b).copyWith(fontWeight: FontWeight.w600)),
                if ((item.detail ?? '').isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    item.detail!,
                    style: AppType.meta(b).copyWith(height: 1.45),
                  ),
                ],
                if ((item.clinicianName ?? '').isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    item.clinicianName!,
                    style: AppType.meta(b).copyWith(
                      fontSize: 11,
                      color: tone.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, size: 18),
            color: AppType.inkMuted(b),
            tooltip: l10n.actionPlanDelete,
            onPressed: () =>
                ref.read(actionPlanControllerProvider).deleteItem(item.id),
          ),
        ],
      ),
    );
  }

  IconData _clinicianIcon(String kind) => switch (kind) {
        'medication' => Icons.medication_rounded,
        'session' => Icons.event_available_rounded,
        'followUp' => Icons.schedule_rounded,
        _ => Icons.medical_information_rounded,
      };
}

enum _EditorMode { goal, rule, clinician }

/// Bottom sheet for adding one item. Owns its controllers so they are disposed
/// with the sheet, not while the close animation still paints them.
class _ItemEditorSheet extends ConsumerStatefulWidget {
  const _ItemEditorSheet({required this.mode});

  final _EditorMode mode;

  @override
  ConsumerState<_ItemEditorSheet> createState() => _ItemEditorSheetState();
}

class _ItemEditorSheetState extends ConsumerState<_ItemEditorSheet> {
  final _first = TextEditingController();
  final _second = TextEditingController();
  final _third = TextEditingController();
  ActionItemKind _kind = ActionItemKind.goal;

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    _third.dispose();
    super.dispose();
  }

  bool get _canSave => _first.text.trim().isNotEmpty;

  Future<void> _save() async {
    final controller = ref.read(actionPlanControllerProvider);
    switch (widget.mode) {
      case _EditorMode.goal:
        await controller.addGoal(_first.text);
      case _EditorMode.rule:
        await controller.addRule(
          trigger: _first.text,
          response: _second.text,
        );
      case _EditorMode.clinician:
        await controller.addClinicianItem(
          kind: _kind,
          title: _first.text,
          detail: _second.text.isEmpty ? null : _second.text,
          clinicianName: _third.text.isEmpty ? null : _third.text,
        );
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    final title = switch (widget.mode) {
      _EditorMode.goal => l10n.actionPlanAddGoal,
      _EditorMode.rule => l10n.actionPlanAddRule,
      _EditorMode.clinician => l10n.actionPlanAddClinicianItem,
    };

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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppType.section(b)),
            const SizedBox(height: Space.md),
            if (widget.mode == _EditorMode.clinician) ...[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final kind in const [
                    ActionItemKind.goal,
                    ActionItemKind.medication,
                    ActionItemKind.session,
                    ActionItemKind.followUp,
                  ])
                    GlassChip(
                      label: _kindLabel(kind, l10n),
                      tone: AccentTone.plum,
                      selected: _kind == kind,
                      onTap: () => setState(() => _kind = kind),
                    ),
                ],
              ),
              const SizedBox(height: Space.md),
            ],
            ClayTextField(
              controller: _first,
              autofocus: true,
              maxLines: 2,
              minLines: 1,
              textInputAction: TextInputAction.next,
              onChanged: (_) => setState(() {}),
              hint: widget.mode == _EditorMode.rule
                  ? l10n.actionPlanTriggerHint
                  : l10n.actionPlanGoalHint,
              label: widget.mode == _EditorMode.rule
                  ? l10n.actionPlanTriggerLabel
                  : l10n.actionPlanItemLabel,
            ),
            if (widget.mode != _EditorMode.goal) ...[
              const SizedBox(height: Space.sm),
              ClayTextField(
                controller: _second,
                maxLines: 3,
                minLines: 2,
                hint: widget.mode == _EditorMode.rule
                    ? l10n.actionPlanResponseHint
                    : l10n.actionPlanDetailHint,
                label: widget.mode == _EditorMode.rule
                    ? l10n.actionPlanResponseLabel
                    : l10n.actionPlanDetailHint,
              ),
            ],
            if (widget.mode == _EditorMode.clinician) ...[
              const SizedBox(height: Space.sm),
              ClayTextField(
                controller: _third,
                label: l10n.actionPlanClinicianName,
              ),
            ],
            const SizedBox(height: Space.lg),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.cancel),
                  ),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  flex: 2,
                  child: ClayButton(
                    icon: const Icon(Icons.check_rounded, size: 18),
                    onPressed: _canSave ? _save : null,
                    size: ClayButtonSize.medium,
                    isFullWidth: true,
                    child: Text(l10n.actionPlanSave),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _kindLabel(ActionItemKind kind, AppLocalizations l10n) =>
      switch (kind) {
        ActionItemKind.medication => l10n.planKindMedication,
        ActionItemKind.session => l10n.planKindSession,
        ActionItemKind.followUp => l10n.planKindFollowUp,
        _ => l10n.planKindGoal,
      };
}
