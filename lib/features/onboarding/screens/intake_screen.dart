import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/i18n/generated/app_localizations.dart';
import '../../../core/prefs.dart';
import '../intake_labels.dart';
import '../../../shared/widgets/clay_widgets.dart';

class IntakeScreen extends ConsumerStatefulWidget {
  const IntakeScreen({super.key});

  @override
  ConsumerState<IntakeScreen> createState() => _IntakeScreenState();
}

class _IntakeScreenState extends ConsumerState<IntakeScreen> {
  int _step = 0;

  final Set<String> _selectedAddictions = {};
  final List<String> _customAddictions = [];
  String? _startedDuration;
  final Set<String> _selectedHabits = {};
  final List<String> _customHabits = [];
  bool _challengeAccepted = false;

  final TextEditingController _customAddictionController =
      TextEditingController();
  final TextEditingController _customHabitController = TextEditingController();

  @override
  void dispose() {
    _customAddictionController.dispose();
    _customHabitController.dispose();
    super.dispose();
  }

  // Presets are stable ids; labels come from intake_labels.dart so the
  // screen renders in the selected language. Custom entries are stored
  // as the raw text the user typed.
  final _addictions = const [
    ('smoking', Icons.smoking_rooms_rounded),
    ('vaping', Icons.air_rounded),
    ('alcohol', Icons.local_bar_rounded),
    ('phone', Icons.phone_android_rounded),
    ('gambling', Icons.casino_rounded),
    ('other', Icons.medical_services_rounded),
  ];

  final _durations = kIntakeDurationIds;

  final _habits = const [
    ('pushups', Icons.fitness_center_rounded),
    ('reading', Icons.menu_book_rounded),
    ('music', Icons.music_note_rounded),
    ('meditation', Icons.self_improvement_rounded),
    ('sports', Icons.sports_soccer_rounded),
  ];

  void _nextStep() {
    if (_step < 3) {
      setState(() => _step++);
    } else {
      _saveAndProceed();
    }
  }

  void _previousStep() {
    if (_step > 0) {
      setState(() => _step--);
    }
  }

  Future<void> _saveAndProceed() async {
    final prefs = ref.read(sharedPreferencesProvider);
    // Persist canonical English labels (custom entries verbatim) so the
    // profile screen can re-localize them in whatever language is active.
    final addictions = _selectedAddictions.isEmpty
        ? const ['Smoking / Cigarettes']
        : _selectedAddictions.map(intakeAddictionCanonical).toList();
    final habits = _selectedHabits.isEmpty
        ? const ['Push-ups & Fitness']
        : _selectedHabits.map(intakeHabitCanonical).toList();

    await prefs.setString(PrefKeys.addictionType, addictions.join(', '));
    await prefs.setStringList(PrefKeys.addictionTypesList, addictions);
    await prefs.setString(
      PrefKeys.startedDuration,
      _startedDuration == null
          ? '1-3 years'
          : intakeDurationCanonical(_startedDuration!),
    );
    await prefs.setString(PrefKeys.preferredHabit, habits.join(', '));
    await prefs.setStringList(PrefKeys.preferredHabitsList, habits);

    if (!mounted) return;
    context.go('/privacy');
  }

  void _toggleSelection(Set<String> target, String item) {
    setState(() {
      if (!target.add(item)) {
        target.remove(item);
      }
    });
  }

  void _addCustomItem({
    required TextEditingController controller,
    required List<String> customList,
    required Set<String> selectedSet,
    required Map<String, String> presetLookup,
  }) {
    final value = controller.text.trim();
    if (value.isEmpty) return;

    final lower = value.toLowerCase();
    final existingPresetId = presetLookup[lower];
    final existingCustom = customList.cast<String?>().firstWhere(
          (c) => c!.toLowerCase() == lower,
          orElse: () => null,
        );

    setState(() {
      if (existingPresetId != null) {
        selectedSet.add(existingPresetId);
      } else if (existingCustom != null) {
        selectedSet.add(existingCustom);
      } else {
        customList.add(value);
        selectedSet.add(value);
      }
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        leading: _step > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                tooltip: AppLocalizations.of(context)!.backLabel,
                onPressed: _previousStep,
              )
            : null,
        title: Text(l10n.intakeStepOf(_step + 1, 4)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress Bar
              LinearProgressIndicator(
                value: (_step + 1) / 4,
                color: theme.colorScheme.primary,
                backgroundColor: theme.colorScheme.primaryContainer,
              ),

              const SizedBox(height: 24),

              Expanded(
                child: SingleChildScrollView(
                  child: _buildCurrentStep(theme),
                ),
              ),

              const SizedBox(height: 16),

              ClayButton(
                onPressed: _canProceed() ? _nextStep : null,
                variant: ClayButtonVariant.primary,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(
                  _step == 3
                      ? l10n.intakeAcceptChallengeContinue
                      : l10n.nextLabel,
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  bool _canProceed() {
    switch (_step) {
      case 0:
        return _selectedAddictions.isNotEmpty;
      case 1:
        return _startedDuration != null;
      case 2:
        return _selectedHabits.isNotEmpty;
      case 3:
        return _challengeAccepted;
      default:
        return true;
    }
  }

  Widget _buildCurrentStep(ThemeData theme) {
    switch (_step) {
      case 0:
        return _buildAddictionStep(theme);
      case 1:
        return _buildDurationStep(theme);
      case 2:
        return _buildHabitStep(theme);
      case 3:
        return _buildChallengeStep(theme);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildAddictionStep(ThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    final items = [
      ..._addictions,
      for (final custom in _customAddictions)
        (custom, Icons.add_circle_outline_rounded),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.intakeAddictionQuestion,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.intakeAddictionHint,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 10),
        ClayChip(
          label: l10n.intakeSelectedCount(_selectedAddictions.length),
          selected: _selectedAddictions.isNotEmpty,
        ),
        const SizedBox(height: 16),
        ...items.map((item) {
          final isSelected = _selectedAddictions.contains(item.$1);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ClayCard(
              depth: isSelected ? ClayDepth.level2 : ClayDepth.level1,
              onTap: () => _toggleSelection(_selectedAddictions, item.$1),
              padding: const EdgeInsets.all(16),
              color: isSelected
                  ? theme.colorScheme.primaryContainer.withValues(alpha: 0.5)
                  : null,
              child: Row(
                children: [
                  Icon(
                    item.$2,
                    color: isSelected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      intakeAddictionLabel(l10n, item.$1),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected ? theme.colorScheme.primary : null,
                      ),
                    ),
                  ),
                  Icon(
                    isSelected
                        ? Icons.check_box_rounded
                        : Icons.check_box_outline_blank_rounded,
                    color: isSelected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface.withValues(alpha: 0.35),
                  ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 4),
        _CustomEntryRow(
          controller: _customAddictionController,
          hintText: l10n.intakeAddCustomAddiction,
          addLabel: l10n.intakeAddButton,
          onAdd: () => _addCustomItem(
            controller: _customAddictionController,
            customList: _customAddictions,
            selectedSet: _selectedAddictions,
            presetLookup: intakePresetLookup(
              l10n,
              kIntakeAddictionIds,
              intakeAddictionLabel,
              kIntakeAddictionCanonical,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDurationStep(ThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.intakeDurationQuestion,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.intakeDurationHint,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 20),
        ..._durations.map((durationId) {
          final isSelected = _startedDuration == durationId;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ClayCard(
              depth: isSelected ? ClayDepth.level2 : ClayDepth.level1,
              onTap: () => setState(() => _startedDuration = durationId),
              padding: const EdgeInsets.all(16),
              color: isSelected ? theme.colorScheme.primaryContainer.withValues(alpha: 0.5) : null,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          intakeDurationLabel(l10n, durationId),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                            color: isSelected ? theme.colorScheme.primary : null,
                          ),
                        ),
                        Text(
                          intakeDurationSubLabel(l10n, durationId),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isSelected)
                    Icon(Icons.check_circle_rounded, color: theme.colorScheme.primary),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildHabitStep(ThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    final items = [
      ..._habits,
      for (final custom in _customHabits) (custom, Icons.favorite_rounded),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.intakeHobbyQuestion,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.intakeHobbyHint,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 10),
        ClayChip(
          label: l10n.intakeSelectedCount(_selectedHabits.length),
          selected: _selectedHabits.isNotEmpty,
        ),
        const SizedBox(height: 16),
        ...items.map((item) {
          final isSelected = _selectedHabits.contains(item.$1);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ClayCard(
              depth: isSelected ? ClayDepth.level2 : ClayDepth.level1,
              onTap: () => _toggleSelection(_selectedHabits, item.$1),
              padding: const EdgeInsets.all(16),
              color: isSelected
                  ? theme.colorScheme.primaryContainer.withValues(alpha: 0.5)
                  : null,
              child: Row(
                children: [
                  Icon(
                    item.$2,
                    color: isSelected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      intakeHabitLabel(l10n, item.$1),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected ? theme.colorScheme.primary : null,
                      ),
                    ),
                  ),
                  Icon(
                    isSelected
                        ? Icons.check_box_rounded
                        : Icons.check_box_outline_blank_rounded,
                    color: isSelected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface.withValues(alpha: 0.35),
                  ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 4),
        _CustomEntryRow(
          controller: _customHabitController,
          hintText: l10n.intakeAddCustomHobby,
          addLabel: l10n.intakeAddButton,
          onAdd: () => _addCustomItem(
            controller: _customHabitController,
            customList: _customHabits,
            selectedSet: _selectedHabits,
            presetLookup: intakePresetLookup(
              l10n,
              kIntakeHabitIds,
              intakeHabitLabel,
              kIntakeHabitCanonical,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChallengeStep(ThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClayCard(
          depth: ClayDepth.level2,
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: theme.colorScheme.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.fitness_center_rounded,
                  size: 36,
                  color: theme.colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.intakeChallengeTitle,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.intakeChallengeBody,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        ClayCard(
          depth: ClayDepth.level1,
          onTap: () => setState(() => _challengeAccepted = !_challengeAccepted),
          padding: const EdgeInsets.all(16),
          color: _challengeAccepted ? theme.colorScheme.primaryContainer.withValues(alpha: 0.5) : null,
          child: Row(
            children: [
              Checkbox(
                value: _challengeAccepted,
                onChanged: (val) => setState(() => _challengeAccepted = val ?? false),
                activeColor: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.intakeChallengeAccept,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: _challengeAccepted ? theme.colorScheme.primary : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CustomEntryRow extends StatelessWidget {
  const _CustomEntryRow({
    required this.controller,
    required this.hintText,
    required this.addLabel,
    required this.onAdd,
  });

  final TextEditingController controller;
  final String hintText;
  final String addLabel;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ClayTextField(
            controller: controller,
            hint: hintText,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => onAdd(),
          ),
        ),
        const SizedBox(width: 10),
        ClayButton(
          icon: const Icon(Icons.add_rounded, size: 18),
          onPressed: onAdd,
          variant: ClayButtonVariant.secondary,
          size: ClayButtonSize.medium,
          child: Text(addLabel),
        ),
      ],
    );
  }
}
