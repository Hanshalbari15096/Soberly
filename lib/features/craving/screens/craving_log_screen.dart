import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/clay_widgets.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../providers/craving_providers.dart';

const _triggerKeys = [
  'Stress',
  'Boredom',
  'Sadness',
  'Anger',
  'Social',
  'Alcohol',
  'Smoke',
  'Habit',
];

class CravingLogScreen extends ConsumerStatefulWidget {
  const CravingLogScreen({super.key});

  @override
  ConsumerState<CravingLogScreen> createState() => _CravingLogScreenState();
}

class _CravingLogScreenState extends ConsumerState<CravingLogScreen> {
  double _intensity = 3;
  final Set<String> _selected = {};
  int _mood = 2; // 1..5

  static const _moodEmojis = [
    '😢',
    '😟',
    '😐',
    '🙂',
    '😄',
  ];

  static const _triggerEmojis = <String, String>{
    'Stress': '😣',
    'Boredom': '🥱',
    'Sadness': '😔',
    'Anger': '😠',
    'Social': '👥',
    'Alcohol': '🍺',
    'Smoke': '🚬',
    'Habit': '🔁',
  };

  static String _intensityEmoji(int level) {
    if (level <= 3) return '😌';
    if (level <= 6) return '😬';
    return '🔥';
  }

  Future<void> _logCraving() async {
    await ref.read(cravingControllerProvider).addCraving(
          intensity: _intensity.round(),
          triggers: _selected,
          mood: _mood + 1,
        );
    if (mounted) {
      context.pushReplacement('/coping');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final today = ref.watch(cravingsTodayProvider).valueOrNull ?? 0;
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    final triggerLabels = <String, String>{
      'Stress': l10n.triggerStress,
      'Boredom': l10n.triggerBoredom,
      'Sadness': l10n.triggerSadness,
      'Anger': l10n.triggerAnger,
      'Social': l10n.triggerSocial,
      'Alcohol': l10n.triggerAlcohol,
      'Smoke': l10n.triggerSmoke,
      'Habit': l10n.triggerHabit,
    };
    final moodLabels = [
      l10n.moodVerySad,
      l10n.moodSad,
      l10n.moodNeutral,
      l10n.moodHappy,
      l10n.moodVeryHappy,
    ];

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
        title: Text(l10n.logCraving),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ClayButton(
              onPressed: () => context.push('/sos'),
              variant: ClayButtonVariant.sos,
              size: ClayButtonSize.small,
              child: Text(l10n.sosShort),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              l10n.cravingStrengthTitle,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            ClayCard(
              depth: ClayDepth.level1,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.cravingMild,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          )),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _intensityEmoji(_intensity.round()),
                            style: const TextStyle(fontSize: 22),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${_intensity.round()}',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.primary,
                              fontFeatures: const [FontFeature.tabularFigures()],
                            ),
                          ),
                        ],
                      ),
                      Text(l10n.cravingSevere,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          )),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Slider(
                    value: _intensity,
                    min: 1,
                    max: 10,
                    divisions: 9,
                    label: '${_intensity.round()}/10',
                    onChanged: (v) => setState(() => _intensity = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Text(
              l10n.cravingTriggerTitle,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in _triggerKeys)
                  ClayChip(
                    icon: Text(
                      _triggerEmojis[t] ?? '•',
                      style: const TextStyle(fontSize: 15),
                    ),
                    label: triggerLabels[t] ?? t,
                    selected: _selected.contains(t),
                    onSelected: (v) => setState(() {
                      v ? _selected.add(t) : _selected.remove(t);
                    }),
                  ),
              ],
            ),
            const SizedBox(height: 24),

            Text(
              l10n.cravingMoodTitle,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            ClayCard(
              depth: ClayDepth.level1,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (int i = 0; i < _moodEmojis.length; i++)
                    Expanded(
                      child: Semantics(
                        button: true,
                        selected: _mood == i,
                        label: moodLabels[i],
                        child: Tooltip(
                          message: moodLabels[i],
                          child: InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () => setState(() => _mood = i),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 2,
                                vertical: 4,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  AnimatedContainer(
                                    duration: reduceMotion
                                        ? Duration.zero
                                        : const Duration(milliseconds: 160),
                                    width: 48,
                                    height: 48,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: _mood == i
                                          ? theme.colorScheme.primaryContainer
                                          : theme.colorScheme
                                              .surfaceContainerHighest
                                              .withValues(alpha: 0.45),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: _mood == i
                                            ? theme.colorScheme.primary
                                            : Colors.transparent,
                                        width: 2.2,
                                      ),
                                      boxShadow: _mood == i
                                          ? [
                                              BoxShadow(
                                                color: theme.colorScheme.primary
                                                    .withValues(alpha: 0.28),
                                                blurRadius: 10,
                                              ),
                                            ]
                                          : const [],
                                    ),
                                    child: Text(
                                      _moodEmojis[i],
                                      style: TextStyle(
                                        fontSize: _mood == i ? 26 : 23,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    moodLabels[i],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      fontWeight: _mood == i
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: _mood == i
                                          ? theme.colorScheme.primary
                                          : theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            ClayButton(
              icon: const Icon(Icons.check_rounded, size: 20),
              onPressed: _logCraving,
              variant: ClayButtonVariant.primary,
              size: ClayButtonSize.large,
              isFullWidth: true,
              child: Text(l10n.logCraving),
            ),
            const SizedBox(height: 12),

            Center(
              child: Text(
                l10n.cravingLoggedCount(today),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
