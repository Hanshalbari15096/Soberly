import 'package:flutter/material.dart' hide Intent;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/design.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../models/chat_message.dart';
import '../models/crisis.dart';
import '../models/intent.dart';
import 'crisis_modal.dart';
import '../providers/mitr_provider.dart';
import '../providers/mitr_settings_provider.dart';

/// Mitr — the offline companion.
///
/// Crisis safety is structural, not cosmetic: the controller runs the detector
/// before any reply is produced, and this screen listens for the resulting
/// [CrisisEvent] to surface the modal. Nothing about the redesign touches that
/// path — the UI only decides how the support card looks once it fires.
class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  late AnimationController _breathController;
  ProviderSubscription<ChatState>? _crisisSub;
  bool _showCrisisModal = false;
  CrisisEvent? _lastCrisisEvent;

  static const List<Intent> _contextChips = [
    Intent.cravingUrge,
    Intent.motivation,
    Intent.checkIn,
    Intent.boredom,
    Intent.stress,
    Intent.sleep,
    Intent.loneliness,
  ];

  @override
  void initState() {
    super.initState();
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _crisisSub =
        ref.listenManual<ChatState>(chatControllerProvider, (previous, next) {
      if (next.lastCrisisEvent != null &&
          next.lastCrisisEvent != previous?.lastCrisisEvent) {
        if (!mounted) return;
        setState(() {
          _showCrisisModal = true;
          _lastCrisisEvent = next.lastCrisisEvent;
        });
      }

      // A streamed reply grows inside one bubble, so the list only has to
      // follow while the user is already at the bottom. If they scrolled up to
      // re-read something, leave them there.
      if (next.isTyping && _isNearBottom()) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_scrollController.hasClients) return;
          _scrollController
              .jumpTo(_scrollController.position.maxScrollExtent);
        });
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(chatControllerProvider.notifier).initialize();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The breathing orb is ambient motion: honour the system reduced-motion
    // setting instead of looping forever underneath the conversation.
    if (MediaQuery.disableAnimationsOf(context)) {
      _breathController.stop();
      _breathController.value = 0.5;
    } else if (!_breathController.isAnimating) {
      _breathController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _crisisSub?.close();
    _scrollController.dispose();
    _textController.dispose();
    _focusNode.dispose();
    _breathController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    _textController.clear();
    _focusNode.unfocus();

    final l10n = AppLocalizations.of(context)!;
    await ref
        .read(chatControllerProvider.notifier)
        .sendMessage(text, l10n.localeName);
    _scrollToBottom();
  }

  /// True when the viewport is at (or within one short swipe of) the bottom.
  /// Before the first message there is nothing to scroll, so the growing reply
  /// should still be followed.
  bool _isNearBottom() {
    if (!_scrollController.hasClients) return true;
    final position = _scrollController.position;
    return (position.maxScrollExtent - position.pixels) < 120;
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        final distance = (_scrollController.position.maxScrollExtent -
                _scrollController.offset)
            .abs();
        // Short jumps snap, long ones glide so the eye can follow.
        final ms = (220 + distance * 0.35).clamp(220, 520).toInt();
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: ms),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  void _onContextChipTap(Intent intent) {
    final l10n = AppLocalizations.of(context)!;
    _textController.text = _suggestionLabel(l10n, intent);
    _sendMessage();
  }

  void _dismissCrisisModal() {
    setState(() {
      _showCrisisModal = false;
      _lastCrisisEvent = null;
    });
    ref.read(chatControllerProvider.notifier).clearCrisis();
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatControllerProvider);
    // "Online" means the user opted in *and* a key is stored — not merely that
    // the last reply happened to come from the model. Otherwise the badge would
    // read "Offline" right up until the first streamed answer.
    final onlineEnabled = ref.watch(mitrOnlineEnabledProvider);
    final canPop = context.canPop();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                      Space.gutter, Space.xs, Space.gutter, 0),
                  child: _MitrHeader(
                    breathController: _breathController,
                    isOnline: onlineEnabled || chatState.isOnlineActive,
                    onBack: canPop ? () => context.pop() : null,
                  ),
                ),
                Expanded(
                  child: chatState.messages.isEmpty
                      ? _EmptyState(
                          breathController: _breathController,
                          onSuggestionTap: _onContextChipTap,
                        )
                      : Builder(
                          builder: (context) {
                            final showThinking = chatState.isTyping &&
                                !chatState.messages.any((m) => m.id < 0);
                            final count = chatState.messages.length +
                                (showThinking ? 1 : 0);
                            return ListView.builder(
                              controller: _scrollController,
                              padding: const EdgeInsets.fromLTRB(
                                Space.gutter,
                                Space.md,
                                Space.gutter,
                                Space.sm,
                              ),
                              itemCount: count,
                              itemBuilder: (context, index) {
                                if (showThinking &&
                                    index == chatState.messages.length) {
                                  return _TypingBubble(
                                    label: AppLocalizations.of(context)!
                                        .mitrThinking,
                                  );
                                }
                                return _ChatBubble(
                                  message: chatState.messages[index],
                                  isLast: index == count - 1,
                                );
                              },
                            );
                          },
                        ),
                ),
                if (chatState.lastCrisisEvent != null)
                  _InlineCrisisCard(
                    event: chatState.lastCrisisEvent!,
                    onCallNow: () => setState(() {
                      _showCrisisModal = true;
                      _lastCrisisEvent = chatState.lastCrisisEvent;
                    }),
                    onDismiss: () =>
                        ref.read(chatControllerProvider.notifier).clearCrisis(),
                  ),
                if (chatState.messages.isNotEmpty)
                  _ContextChips(chips: _contextChips, onTap: _onContextChipTap),
                _Composer(
                  controller: _textController,
                  focusNode: _focusNode,
                  onSend: _sendMessage,
                  isLoading: chatState.isTyping,
                ),
              ],
            ),
            if (_showCrisisModal && _lastCrisisEvent != null)
              CrisisModal(
                event: _lastCrisisEvent!,
                onDismiss: _dismissCrisisModal,
                // Hide the modal only — the crisis event stays set, so the
                // inline card is still there when the user comes back.
                onFindSupport: () {
                  setState(() => _showCrisisModal = false);
                  context.push('/centres');
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// Orb + name + live status dot.
class _MitrHeader extends StatelessWidget {
  const _MitrHeader({
    required this.breathController,
    this.isOnline = false,
    this.onBack,
  });

  final AnimationController breathController;
  final bool isOnline;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final t = Tone.fromTheme(
      context,
      isOnline ? AccentTone.sage : AccentTone.teal,
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 88),
      child: Padding(
        padding: const EdgeInsets.only(bottom: Space.xs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 44,
              child: onBack == null
                  ? const SizedBox.shrink()
                  : GlassIconButton(
                      icon: Icons.arrow_back_ios_new_rounded,
                      size: 44,
                      iconSize: 16,
                      tooltip: l10n.backLabel,
                      onTap: onBack,
                    ),
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _BreathingOrb(controller: breathController, size: 46),
                  const SizedBox(height: 6),
                  Text(
                    l10n.mitrTitle,
                    textAlign: TextAlign.center,
                    style: AppType.section(b).copyWith(fontSize: 21),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: t.deep,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: t.deep.withValues(alpha: 0.5),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          isOnline
                              ? l10n.mitrStatusOnline
                              : l10n.mitrStatusOffline,
                          style: AppType.meta(b).copyWith(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 44,
              child: Align(
                alignment: Alignment.topRight,
                child: Consumer(
                  builder: (context, ref, _) {
                    final hasCrisis =
                        ref.watch(chatControllerProvider).lastCrisisEvent !=
                            null;
                    return GlassPanel(
                      radius: 22,
                      tier: GlassTier.thin,
                      blur: true,
                      padding: EdgeInsets.zero,
                      child: SizedBox(
                        width: 44,
                        height: 44,
                        child: PopupMenuButton<String>(
                          tooltip: l10n.mitrMoreOptions,
                          icon: Icon(
                            Icons.more_horiz_rounded,
                            size: 20,
                            color: AppType.ink(b),
                          ),
                          onSelected: (value) {
                            if (value == 'sos') {
                              context.push('/sos');
                            } else if (value == 'clear') {
                              ref
                                  .read(chatControllerProvider.notifier)
                                  .clearCrisis();
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 'sos',
                              child: Text(l10n.mitrOpenSos),
                            ),
                            if (hasCrisis)
                              PopupMenuItem(
                                value: 'clear',
                                child: Text(l10n.mitrClearCrisis),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.breathController,
    required this.onSuggestionTap,
  });

  final AnimationController breathController;
  final void Function(Intent) onSuggestionTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
          Space.gutter, Space.xl, Space.gutter, Space.md),
      children: [
        Center(
          child: AnimatedBuilder(
            animation: breathController,
            builder: (context, child) => Transform.scale(
              scale: 0.96 + (breathController.value * 0.06),
              child: child,
            ),
            child: _BreathingOrb(controller: breathController, size: 128),
          ),
        ),
        const SizedBox(height: Space.lg),
        Text(
          l10n.mitrTalkTitle,
          textAlign: TextAlign.center,
          style: AppType.greeting(b),
        ),
        const SizedBox(height: Space.sm),
        Text(
          l10n.mitrIntroBody,
          textAlign: TextAlign.center,
          style: AppType.bodyMuted(b).copyWith(height: 1.55),
        ),
        const SizedBox(height: Space.xl),
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: Space.sm),
          child: Text(l10n.mitrSuggestionHeading,
              style: AppType.section(b).copyWith(fontSize: 18)),
        ),
        for (final suggestion in const [
          (Intent.cravingUrge, AccentTone.sand),
          (Intent.motivation, AccentTone.teal),
          (Intent.boredom, AccentTone.sky),
          (Intent.stress, AccentTone.rose),
          (Intent.sleep, AccentTone.sky),
          (Intent.loneliness, AccentTone.plum),
          (Intent.checkIn, AccentTone.plum),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: Space.xs),
            child: _SuggestionRow(
              intent: suggestion.$1,
              tone: suggestion.$2,
              onTap: () => onSuggestionTap(suggestion.$1),
            ),
          ),
      ],
    );
  }
}

class _SuggestionRow extends StatelessWidget {
  const _SuggestionRow({
    required this.intent,
    required this.tone,
    required this.onTap,
  });

  final Intent intent;
  final AccentTone tone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final t = Tone.fromTheme(context, tone);

    final label = _suggestionLabel(l10n, intent);

    return GlassPanel(
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.16 : 0.24,
      radius: 20,
      padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: 14),
      onTap: onTap,
      semanticLabel: label,
      child: Row(
        children: [
          Icon(
            switch (intent) {
              Intent.cravingUrge => Icons.waves_rounded,
              Intent.motivation => Icons.bolt_rounded,
              Intent.boredom => Icons.hourglass_empty_rounded,
              Intent.stress => Icons.spa_rounded,
              Intent.sleep => Icons.bedtime_rounded,
              Intent.loneliness => Icons.person_outline_rounded,
              _ => Icons.check_circle_outline_rounded,
            },
            size: 17,
            color: t.ink,
          ),
          const SizedBox(width: Space.sm),
          Expanded(
            child: Text(
              label,
              style: AppType.label(b, weight: FontWeight.w500).copyWith(
                fontSize: 14.5,
                height: 1.3,
                color: t.ink,
              ),
            ),
          ),
          const SizedBox(width: Space.xs),
          Icon(
            Icons.arrow_outward_rounded,
            size: 16,
            color: t.ink.withValues(alpha: 0.72),
          ),
        ],
      ),
    );
  }
}

/// Assistant bubbles are tinted teal, user bubbles tinted sand — the same
/// pastel language as the tags, so a conversation reads as two voices rather
/// than two widgets.
class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message, required this.isLast});

  final ChatMessage message;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final isUser = message.sender == ChatSender.user;
    final t =
        Tone.fromTheme(context, isUser ? AccentTone.sand : AccentTone.teal);
    final action = (!isUser && message.detectedIntent != null)
        ? _actionFor(l10n, message.detectedIntent!)
        : null;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          top: 4,
          bottom: isLast ? Space.xs : 4,
          left: isUser ? 46 : 0,
          right: isUser ? 0 : 46,
        ),
        child: Column(
          crossAxisAlignment:
              isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            GlassPanel(
              tint: t.fill,
              tintOpacity: b == Brightness.dark ? 0.30 : 0.75,
              radius: isUser ? 22 : 22,
              padding: const EdgeInsets.symmetric(
                  horizontal: Space.md, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.message,
                    style: AppType.body(b).copyWith(
                      color: t.ink,
                      height: 1.5,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  if (message.detectedIntent != null &&
                      message.detectedIntent != Intent.unknown) ...[
                    const SizedBox(height: Space.xs),
                    GlassChip(
                      label: _intentLabel(l10n, message.detectedIntent!),
                      tone: isUser ? AccentTone.sand : AccentTone.teal,
                    ),
                  ],
                  if (action != null) ...[
                    const SizedBox(height: Space.xs),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GlassChip(
                        label: action.$1,
                        tone: AccentTone.teal,
                        icon: action.$3,
                        onTap: () => context.push(action.$2),
                      ),
                    ),
                  ],
                  if (message.isCrisis) ...[
                    const SizedBox(height: Space.xs),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: BrandCoral.base.withValues(alpha: 0.14),
                        borderRadius: Radii.chipR,
                        border: Border.all(
                          color: BrandCoral.inkFor(b).withValues(alpha: 0.45),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            size: 13,
                            color: BrandCoral.inkFor(b),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            AppLocalizations.of(context)!.crisisSupport,
                            style: AppType.meta(b).copyWith(
                              color: BrandCoral.inkFor(b),
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 3),
            Text(
              _formatTime(message.timestamp),
              style: AppType.meta(b).copyWith(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  /// Next step offered under a Mitr reply, matched to what was detected.
  ///
  /// Label reuse keeps every string in the ARB catalogue: these are the same
  /// words the destination screens already use. Check-ins get no chip — a
  /// greeting needs no homework.
  (String, String, IconData)? _actionFor(
          AppLocalizations l10n, Intent intent) =>
      switch (intent) {
        Intent.cravingUrge => (
            l10n.recBreathe,
            '/coping/breathing',
            Icons.air_rounded
          ),
        Intent.stress => (
            l10n.copingGroundingTitle,
            '/coping/grounding',
            Icons.visibility_rounded,
          ),
        Intent.boredom => (
            l10n.copingHubTitle,
            '/coping',
            Icons.hourglass_empty_rounded,
          ),
        Intent.relapseGuilt => (
            l10n.recJournal,
            '/journal',
            Icons.edit_note_rounded,
          ),
        Intent.motivation => (
            l10n.actionPlanTitle,
            '/action-plan',
            Icons.flag_rounded,
          ),
        _ => null,
      };

  String _formatTime(DateTime time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
}

/// Chip label for a detected intent. Every label comes from the ARB catalogue:
/// a conversation that mixes Hindi and English UI must not leak English-only
/// tags into the Hindi build.
String _intentLabel(AppLocalizations l10n, Intent intent) => switch (intent) {
      Intent.cravingUrge => l10n.mitrIntentCraving,
      Intent.relapseGuilt => l10n.mitrIntentRelapse,
      Intent.boredom => l10n.mitrIntentBoredom,
      Intent.stress => l10n.mitrIntentStress,
      Intent.motivation => l10n.mitrIntentMotivation,
      Intent.checkIn => l10n.mitrIntentCheckIn,
      Intent.sleep => l10n.mitrIntentSleep,
      Intent.loneliness => l10n.mitrIntentLoneliness,
      Intent.anger => l10n.mitrIntentAnger,
      Intent.family => l10n.mitrIntentFamily,
      Intent.unknown => l10n.mitrIntentGeneral,
    };

/// The sentence a suggestion chip sends on the user's behalf.
String _suggestionLabel(AppLocalizations l10n, Intent intent) =>
    switch (intent) {
      Intent.cravingUrge => l10n.mitrSuggestionCraving,
      Intent.motivation => l10n.mitrSuggestionMotivation,
      Intent.boredom => l10n.mitrSuggestionBoredom,
      Intent.stress => l10n.mitrSuggestionStress,
      Intent.sleep => l10n.mitrSuggestionSleep,
      Intent.loneliness => l10n.mitrSuggestionLonely,
      _ => l10n.mitrSuggestionCheckIn,
    };

/// Inline crisis support. Deliberately louder than any other card, but it
/// never replaces the modal — it is a second chance to reach the helpline.
class _InlineCrisisCard extends StatelessWidget {
  const _InlineCrisisCard({
    required this.event,
    required this.onCallNow,
    required this.onDismiss,
  });

  final CrisisEvent event;
  final VoidCallback onCallNow;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final coralInk = BrandCoral.inkFor(b);

    return Padding(
      padding:
          const EdgeInsets.fromLTRB(Space.gutter, Space.xs, Space.gutter, 0),
      child: GlassPanel(
        tint: b == Brightness.dark ? BrandCoral.deep : const Color(0xFFFDEDEB),
        tintOpacity: b == Brightness.dark ? 0.30 : 0.78,
        radius: 22,
        padding:
            const EdgeInsets.fromLTRB(Space.sm, Space.sm, Space.xs, Space.sm),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: coralInk.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.volunteer_activism_rounded,
                size: 17,
                color: coralInk,
              ),
            ),
            const SizedBox(width: Space.xs),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.crisisDetected,
                    style: AppType.label(b, weight: FontWeight.w700).copyWith(
                      color: coralInk,
                      fontSize: 13.5,
                    ),
                  ),
                  Text(
                    l10n.crisisInlineBody,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppType.meta(b).copyWith(height: 1.3),
                  ),
                ],
              ),
            ),
            const SizedBox(width: Space.xs),
            ClayButton(
              icon: const Icon(Icons.phone_rounded, size: 14),
              onPressed: onCallNow,
              variant: ClayButtonVariant.sos,
              size: ClayButtonSize.small,
              child: Text(l10n.sosCallNow),
            ),
            Semantics(
              button: true,
              label: l10n.closeLabel,
              child: Tooltip(
                message: l10n.closeLabel,
                child: Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: onDismiss,
                    child: SizedBox(
                      width: 44,
                      height: 44,
                      child: Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: AppType.inkMuted(b),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final t = Tone.fromTheme(context, AccentTone.teal);

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(top: 4, bottom: Space.xs, right: 46),
        child: GlassPanel(
          tint: t.fill,
          tintOpacity: b == Brightness.dark ? 0.24 : 0.65,
          radius: 22,
          padding:
              const EdgeInsets.symmetric(horizontal: Space.md, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(
                  strokeWidth: 1.8,
                  valueColor: AlwaysStoppedAnimation(t.deep),
                ),
              ),
              const SizedBox(width: Space.xs),
              Text(
                '$label...',
                style: AppType.meta(b).copyWith(
                  color: t.ink,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContextChips extends StatelessWidget {
  const _ContextChips({required this.chips, required this.onTap});

  final List<Intent> chips;
  final void Function(Intent) onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(Space.gutter, 6, Space.gutter, 6),
      child: Row(
        children: [
          for (var index = 0; index < chips.length; index++) ...[
            if (index > 0) const SizedBox(width: 6),
            GlassChip(
              label: _suggestionLabel(l10n, chips[index]),
              tone: index.isEven ? AccentTone.sky : AccentTone.sand,
              onTap: () => onTap(chips[index]),
            ),
          ],
        ],
      ),
    );
  }
}

/// Composer: a frosted pill that grows with the message, with the send action
/// as a coral circle. The circle is the only saturated thing on screen.
class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.focusNode,
    required this.onSend,
    required this.isLoading,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSend;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final send = Tone.fromTheme(context, AccentTone.sand);
    final bottomPad = MediaQuery.paddingOf(context).bottom + Space.sm;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        Space.gutter,
        Space.xs,
        Space.gutter,
        bottomPad,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: GlassPanel(
              radius: Radii.chip,
              tier: GlassTier.thin,
              blur: true,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSend(),
                style: AppType.body(b),
                cursorColor: send.deep,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  hintText: l10n.mitrTypeMessage,
                  hintStyle:
                      AppType.body(b).copyWith(color: AppType.inkMuted(b)),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: Space.xs),
          Semantics(
            button: true,
            enabled: !isLoading,
            label: l10n.mitrSend,
            child: Tooltip(
              message: l10n.mitrSend,
              child: PressableScale(
                enabled: !isLoading,
                pressedScale: 0.96,
                child: Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: isLoading ? null : onSend,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            send.deep,
                            Tone.fromTheme(context, AccentTone.teal).deep,
                          ],
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.34)),
                        boxShadow: [
                          BoxShadow(
                            color: send.deep.withValues(alpha: 0.36),
                            blurRadius: 16,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Center(
                        child: isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor:
                                      AlwaysStoppedAnimation(Colors.white),
                                ),
                              )
                            : const Icon(Icons.arrow_upward_rounded,
                                size: 21, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The orb: a soft radial that breathes. Kept cheap — it stacks two radial
/// gradients, no blur filters, so the animation never fights the list scroll.
class _BreathingOrb extends StatelessWidget {
  const _BreathingOrb({required this.controller, required this.size});

  final AnimationController controller;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    final orbStart = dark
        ? Color.lerp(const Color(0xFF1F2D33), cs.primary, 0.45)!
        : Color.lerp(cs.primaryContainer, cs.primary, 0.22)!;
    final orbEnd = dark
        ? Color.lerp(const Color(0xFF1D2430), cs.secondary, 0.35)!
        : Color.lerp(cs.secondaryContainer, cs.secondary, 0.18)!;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final v = controller.value;
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [orbStart, orbEnd],
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: dark ? 0.20 : 0.75),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: cs.primary.withValues(alpha: 0.28 + v * 0.16),
                blurRadius: 18 + v * 12,
                spreadRadius: 1 + v * 3,
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: size * 0.42,
              height: size * 0.42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withValues(alpha: dark ? 0.55 : 0.95),
                    Colors.white.withValues(alpha: 0.10),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
