import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/design.dart';
import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/clay_widgets.dart';
import '../lock_providers.dart';

/// Sits above the router and covers the app with a PIN prompt whenever the lock
/// is on and the current session has not been unlocked.
///
/// It re-locks on every trip to the background, so handing the phone to someone
/// else does not leave the journal open.
class LockGate extends ConsumerStatefulWidget {
  const LockGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<LockGate> createState() => _LockGateState();
}

class _LockGateState extends ConsumerState<LockGate>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      if (ref.read(lockEnabledProvider)) {
        ref.read(unlockedProvider.notifier).state = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final enabled = ref.watch(lockEnabledProvider);
    final unlocked = ref.watch(unlockedProvider);

    if (!enabled || unlocked) return widget.child;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Keep the app mounted underneath so drafts and scroll positions
        // survive an unlock.
        widget.child,
        const Positioned.fill(child: LockScreen()),
      ],
    );
  }
}

/// PIN prompt shown by [LockGate].
class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  final _pin = TextEditingController();
  bool _wrong = false;

  @override
  void dispose() {
    _pin.dispose();
    super.dispose();
  }

  void _submit(String value) {
    final ok = ref.read(lockControllerProvider).verify(value);
    if (ok) {
      ref.read(unlockedProvider.notifier).state = true;
    } else {
      setState(() => _wrong = true);
      _pin.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    return Material(
      color: Colors.transparent,
      child: Container(
        color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.92),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Space.xl),
              child: GlassPanel(
                radius: Radii.panel,
                tier: GlassTier.thick,
                blur: true,
                padding: const EdgeInsets.all(Space.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context)
                            .colorScheme
                            .primaryContainer
                            .withValues(alpha: 0.7),
                      ),
                      child: Icon(
                        Icons.lock_rounded,
                        size: 26,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: Space.md),
                    Text(
                      l10n.settingsLockUnlockTitle,
                      textAlign: TextAlign.center,
                      style: AppType.section(b),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.settingsLockUnlockBody,
                      textAlign: TextAlign.center,
                      style: AppType.meta(b).copyWith(height: 1.5),
                    ),
                    const SizedBox(height: Space.lg),
                    TextField(
                      controller: _pin,
                      autofocus: true,
                      obscureText: true,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      textAlign: TextAlign.center,
                      textInputAction: TextInputAction.done,
                      onChanged: (_) {
                        if (_wrong) setState(() => _wrong = false);
                      },
                      onSubmitted: _submit,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: AppType.stat(b).copyWith(
                        fontSize: 26,
                        letterSpacing: 12,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        hintText: l10n.settingsLockPinHint,
                        errorText: _wrong ? l10n.settingsLockWrongPin : null,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: Space.sm),
                    ClayButton(
                      icon: const Icon(Icons.lock_open_rounded, size: 18),
                      onPressed: () {
                        if (_pin.text.length == 4) _submit(_pin.text);
                      },
                      size: ClayButtonSize.large,
                      isFullWidth: true,
                      child: Text(l10n.settingsLockUnlock),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Prompts for a new PIN twice. Returns null when the user cancels.
Future<String?> showPinSetupDialog(BuildContext context) {
  return showDialog<String>(
    context: context,
    builder: (_) => const _PinSetupDialog(),
  );
}

class _PinSetupDialog extends StatefulWidget {
  const _PinSetupDialog();

  @override
  State<_PinSetupDialog> createState() => _PinSetupDialogState();
}

class _PinSetupDialogState extends State<_PinSetupDialog> {
  final _first = TextEditingController();
  final _second = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = AppLocalizations.of(context)!;
    final first = _first.text.trim();
    final second = _second.text.trim();
    if (first.length != 4) {
      setState(() => _error = l10n.settingsLockPinInvalid);
      return;
    }
    if (first != second) {
      setState(() => _error = l10n.settingsLockPinMismatch);
      return;
    }
    Navigator.of(context).pop(first);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.settingsLockPinTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _first,
            autofocus: true,
            obscureText: true,
            keyboardType: TextInputType.number,
            maxLength: 4,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: l10n.settingsLockPinTitle,
              counterText: '',
              errorText: _error,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _second,
            obscureText: true,
            keyboardType: TextInputType.number,
            maxLength: 4,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: l10n.settingsLockPinConfirm,
              counterText: '',
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l10n.actionPlanSave),
        ),
      ],
    );
  }
}
