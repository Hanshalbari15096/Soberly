import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../core/prefs.dart';
import '../../../shared/widgets/clay_widgets.dart';

/// Offline 4-quadrant Cost-Benefit Analysis worksheet.
///
/// Helps the user compare benefits of staying clean, real costs of using,
/// triggers/pulls, and practical healthy swaps saved locally on-device.
class CostBenefitScreen extends ConsumerStatefulWidget {
  const CostBenefitScreen({super.key});

  @override
  ConsumerState<CostBenefitScreen> createState() => _CostBenefitScreenState();
}

class _CostBenefitScreenState extends ConsumerState<CostBenefitScreen> {
  final Map<String, List<String>> _sections = {
    'benefits': <String>[],
    'costs': <String>[],
    'pulls': <String>[],
    'swaps': <String>[],
  };

  final Map<String, TextEditingController> _controllers = {
    'benefits': TextEditingController(),
    'costs': TextEditingController(),
    'pulls': TextEditingController(),
    'swaps': TextEditingController(),
  };

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    final prefs = ref.read(sharedPreferencesProvider);
    final raw = prefs.getString(PrefKeys.costBenefitJson);
    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = Map<String, dynamic>.from(jsonDecode(raw) as Map);
        for (final key in _sections.keys) {
          final list = decoded[key];
          if (list is List) {
            _sections[key] = list.map((e) => e.toString()).toList();
          }
        }
        return;
      } catch (_) {}
    }
    // Pre-populate swaps from the user's onboarding hobbies if nothing saved yet.
    final hobbies = prefs.getStringList(PrefKeys.preferredHabitsList) ?? const [];
    if (hobbies.isNotEmpty) {
      _sections['swaps'] = List<String>.from(hobbies);
    }
  }

  Future<void> _persist() async {
    await ref
        .read(sharedPreferencesProvider)
        .setString(PrefKeys.costBenefitJson, jsonEncode(_sections));
  }

  void _addItem(String key) {
    final controller = _controllers[key]!;
    final text = controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _sections[key]!.add(text);
      controller.clear();
    });
    _persist();
  }

  void _removeItem(String key, int index) {
    setState(() {
      _sections[key]!.removeAt(index);
    });
    _persist();
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    final cards = [
      (
        key: 'benefits',
        title: l10n.cbBenefitsClean,
        icon: Icons.wb_sunny_rounded,
        tone: AccentTone.sage,
      ),
      (
        key: 'costs',
        title: l10n.cbCostsUsing,
        icon: Icons.warning_amber_rounded,
        tone: AccentTone.coral,
      ),
      (
        key: 'pulls',
        title: l10n.cbWhatTempts,
        icon: Icons.bolt_rounded,
        tone: AccentTone.sand,
      ),
      (
        key: 'swaps',
        title: l10n.cbHealthySwaps,
        icon: Icons.favorite_rounded,
        tone: AccentTone.teal,
      ),
    ];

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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.costBenefitTitle,
                        style: AppType.screenTitle(b).copyWith(fontSize: 28),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.costBenefitSubtitle,
                        style: AppType.meta(b).copyWith(height: 1.35),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.lg),
            for (final card in cards) ...[
              _QuadrantCard(
                title: card.title,
                icon: card.icon,
                tone: card.tone,
                items: _sections[card.key]!,
                controller: _controllers[card.key]!,
                hintText: l10n.cbAddPrompt,
                addLabel: l10n.intakeAddButton,
                onAdd: () => _addItem(card.key),
                onRemove: (i) => _removeItem(card.key, i),
              ),
              const SizedBox(height: Space.md),
            ],
          ],
        ),
      ),
    );
  }
}

class _QuadrantCard extends StatelessWidget {
  const _QuadrantCard({
    required this.title,
    required this.icon,
    required this.tone,
    required this.items,
    required this.controller,
    required this.hintText,
    required this.addLabel,
    required this.onAdd,
    required this.onRemove,
  });

  final String title;
  final IconData icon;
  final AccentTone tone;
  final List<String> items;
  final TextEditingController controller;
  final String hintText;
  final String addLabel;
  final VoidCallback onAdd;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, tone);

    return GlassPanel(
      tier: GlassTier.regular,
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.20 : 0.35,
      padding: const EdgeInsets.all(Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 19, color: t.ink),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: AppType.section(b).copyWith(fontSize: 17),
                ),
              ),
            ],
          ),
          if (items.isNotEmpty) ...[
            const SizedBox(height: Space.sm),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < items.length; i++)
                  InputChip(
                    label: Text(items[i]),
                    onDeleted: () => onRemove(i),
                    backgroundColor: t.fill,
                    labelStyle: AppType.meta(b).copyWith(
                      color: t.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: Space.sm),
          Row(
            children: [
              Expanded(
                child: ClayTextField(
                  controller: controller,
                  hint: hintText,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => onAdd(),
                ),
              ),
              const SizedBox(width: Space.xs),
              ClayButton(
                icon: const Icon(Icons.add_rounded, size: 17),
                size: ClayButtonSize.medium,
                variant: ClayButtonVariant.secondary,
                onPressed: onAdd,
                child: Text(addLabel),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
