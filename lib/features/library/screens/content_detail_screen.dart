import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/theme/design.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../craving/providers/coping_providers.dart';
import '../models/content_item.dart' as lib_model;
import '../providers/library_providers.dart';

/// Detail view for a bundled library item.
///
/// The hero is an aurora block rather than a photo: every asset ships in the
/// APK, and a gradient reads as "media" without inventing artwork we do not
/// have. Saving is local, so the primary action commits to Drift and the
/// button settles into its saved state.
///
/// Two modes sit under the hero: a reader (the bundled summary, typeset, with
/// a text-size control) and an on-screen guided session. Nothing is streamed:
/// the reader has no network path at all, and the session is a local timer.
class ContentDetailScreen extends ConsumerStatefulWidget {
  const ContentDetailScreen({super.key, required this.item});

  final lib_model.ContentItem item;

  @override
  ConsumerState<ContentDetailScreen> createState() =>
      _ContentDetailScreenState();
}

class _ContentDetailScreenState extends ConsumerState<ContentDetailScreen> {
  bool _saving = false;
  int _mode = 0;
  double _textScale = 1.0;

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _saving = true);
    await ref.read(libraryRepositoryProvider).saveOffline(widget.item);
    ref.invalidate(downloadStatusProvider(widget.item.id));
    ref.invalidate(contentItemsProvider);
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(l10n.savedOffline),
          duration: const Duration(seconds: 2)),
    );
  }

  Future<void> _openExternalLink() async {
    final url = widget.item.externalUrl;
    if (url == null || url.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final uri = Uri.tryParse(url);
    var launched = false;
    if (uri != null) {
      try {
        launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {
        launched = false;
      }
    }
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.couldNotOpenLink),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  String _externalCtaLabel(AppLocalizations l10n) => switch (widget.item.type) {
        lib_model.ContentType.article => l10n.readArticleLink,
        lib_model.ContentType.audio => l10n.listenAudioLink,
        lib_model.ContentType.video => l10n.watchVideoLink,
      };

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final locale = l10n.localeName;
    final item = widget.item;
    final saved = ref.watch(downloadStatusProvider(item.id)).valueOrNull ??
        item.downloaded;

    final tone = switch (item.type) {
      lib_model.ContentType.article => AccentTone.sand,
      lib_model.ContentType.audio => AccentTone.teal,
      lib_model.ContentType.video => AccentTone.sky,
    };
    final t = Tone.fromTheme(context, tone);

    final tags = [
      if (item.tags.isNotEmpty) item.tags.first,
      item.getTypeLabel(locale),
      if (item.durationSeconds != null) item.getFormattedDuration(),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
              Space.gutter, Space.xs, Space.gutter, Space.xxl),
          children: [
            Row(
              children: [
                GlassIconButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  size: 44,
                  iconSize: 16,
                  tooltip: l10n.backLabel,
                  onTap: () => context.pop(),
                ),
                const Spacer(),
                GlassPillButton(
                  label: l10n.shareLabel,
                  icon: Icons.ios_share_rounded,
                  onTap: () => Share.share(
                    '${item.getTitle(locale)}\n\n${item.getDescription(locale)}',
                    subject: item.getTitle(locale),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.md),

            // ---- Hero ---------------------------------------------------
            GestureDetector(
              onTap: item.externalUrl != null ? _openExternalLink : null,
              child: AuroraStrip(
                height: 208,
                borderRadius: BorderRadius.circular(Radii.media),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.40),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.75),
                              width: 1.2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 22,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Icon(
                          item.type == lib_model.ContentType.article
                              ? Icons.menu_book_rounded
                              : Icons.play_arrow_rounded,
                          size: item.type == lib_model.ContentType.article
                              ? 30
                              : 38,
                          color: const Color(0xFF2B3138),
                        ),
                      ),
                      if (item.sourceName != null &&
                          item.sourceName!.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.45),
                            borderRadius: Radii.chipR,
                          ),
                          child: Text(
                            item.sourceName!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: Space.lg),
            Text(item.getTitle(locale), style: AppType.heroTitle(b)),
            const SizedBox(height: Space.sm),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < tags.length; i++)
                  GlassChip(
                    label: tags[i],
                    tone:
                        i == 0 && item.tags.isNotEmpty ? tone : AccentTone.sand,
                  ),
              ],
            ),

            const SizedBox(height: Space.lg),
            GlassSegmented<int>(
              segments: {0: l10n.readerTab, 1: l10n.guidedSession},
              selected: _mode,
              onChanged: (value) => setState(() => _mode = value),
              height: 42,
            ),
            const SizedBox(height: Space.md),

            if (_mode == 0)
              _ReaderView(item: item, textScale: _textScale)
            else
              _GuidedView(item: item),
            if (_mode == 0) ...[
              const SizedBox(height: Space.sm),
              Row(
                children: [
                  _TextSizeButton(
                    icon: Icons.text_decrease_rounded,
                    tooltip: l10n.readerSmaller,
                    onTap: _textScale <= 0.9
                        ? null
                        : () => setState(() => _textScale -= 0.1),
                  ),
                  const SizedBox(width: 8),
                  _TextSizeButton(
                    icon: Icons.text_increase_rounded,
                    tooltip: l10n.readerLarger,
                    onTap: _textScale >= 1.5
                        ? null
                        : () => setState(() => _textScale += 0.1),
                  ),
                ],
              ),
            ],

            const SizedBox(height: Space.xl),
            if (item.externalUrl != null && item.externalUrl!.isNotEmpty) ...[
              ClayButton(
                icon: Icon(
                  item.type == lib_model.ContentType.article
                      ? Icons.open_in_new_rounded
                      : Icons.play_circle_filled_rounded,
                ),
                onPressed: _openExternalLink,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(_externalCtaLabel(l10n)),
              ),
              const SizedBox(height: Space.xs),
              Text(
                l10n.openExternalNote,
                style: AppType.meta(b).copyWith(height: 1.35),
              ),
              const SizedBox(height: Space.md),
            ],
            if (saved)
              ClayButton(
                icon: const Icon(Icons.check_circle_rounded),
                onPressed: null,
                variant: ClayButtonVariant.secondary,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(l10n.downloaded),
              )
            else
              ClayButton(
                icon: const Icon(Icons.download_rounded),
                onPressed: _saving ? null : _save,
                variant: item.externalUrl != null
                    ? ClayButtonVariant.outline
                    : ClayButtonVariant.primary,
                isLoading: _saving,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(l10n.saveOffline),
              ),

            const SizedBox(height: Space.sm),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.offline_bolt_rounded, size: 14, color: t.deep),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _mode == 0
                        ? l10n.readerOfflineNote
                        : l10n.guidedOfflineNote,
                    style: AppType.meta(b).copyWith(height: 1.4),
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

/// The typeset summary. The bundled pack ships a description rather than full
/// article text, so this reads as a short piece and says so, instead of
/// pretending a truncated body is the whole article.
class _ReaderView extends StatelessWidget {
  const _ReaderView({required this.item, required this.textScale});

  final lib_model.ContentItem item;
  final double textScale;

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final locale = l10n.localeName;
    final body = item.getDescription(locale);

    return GlassPanel(
      radius: Radii.panel,
      tier: GlassTier.regular,
      padding:
          const EdgeInsets.fromLTRB(Space.lg, Space.lg, Space.lg, Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.readerSummary.toUpperCase(),
            style: AppType.meta(b).copyWith(
              fontSize: 10.5,
              letterSpacing: 1.0,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: Space.sm),
          Text(
            body.isEmpty ? l10n.readerSummary : body,
            style: AppType.body(b).copyWith(
              fontSize: 17 * textScale,
              height: 1.62,
            ),
          ),
          const SizedBox(height: Space.lg),
          Container(
            padding: const EdgeInsets.fromLTRB(
                Space.md, Space.md, Space.md, Space.sm),
            decoration: BoxDecoration(
              color: AppType.ink(b).withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppType.ink(b).withValues(alpha: 0.06)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.edit_note_rounded,
                      size: 16,
                      color: AppType.inkMuted(b),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.readerPractice,
                      style: AppType.label(b).copyWith(fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerRight,
                  child: GlassPillButton(
                    label: l10n.recJournal,
                    icon: Icons.arrow_forward_rounded,
                    onTap: () => context.push('/journal'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// On-screen session for audio items, or a route into breathing for anything
/// else. Never streams: a session is seconds counted on this device.
class _GuidedView extends ConsumerStatefulWidget {
  const _GuidedView({required this.item});

  final lib_model.ContentItem item;

  @override
  ConsumerState<_GuidedView> createState() => _GuidedViewState();
}

class _GuidedViewState extends ConsumerState<_GuidedView> {
  late int _total;
  late int _left;
  bool _running = false;
  bool _done = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final duration = widget.item.durationSeconds ?? 180;
    _total = duration <= 0 ? 180 : duration;
    _left = _total;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggle() {
    if (_done) return;
    setState(() => _running = !_running);
    if (_running) {
      _timer?.cancel();
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (!mounted) return;
        setState(() {
          _left--;
          if (_left <= 0) {
            _left = 0;
            _running = false;
            _done = true;
            timer.cancel();
          }
        });
        if (_done) {
          // Recorded locally, same table as the coping exercises, so the weekly
          // insight counts it without a second bookkeeping path.
          ref
              .read(copingControllerProvider)
              .log(exercise: 'library', durationSeconds: _total);
        }
      });
    } else {
      _timer?.cancel();
    }
  }

  void _restart() {
    _timer?.cancel();
    setState(() {
      _left = _total;
      _running = false;
      _done = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final isAudio = widget.item.type == lib_model.ContentType.audio;
    if (!isAudio) {
      return GlassPanel(
        radius: Radii.panel,
        tier: GlassTier.regular,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.guidedSession, style: AppType.cardTitle(b)),
            const SizedBox(height: 4),
            Text(
              l10n.guidedOfflineNote,
              style: AppType.meta(b).copyWith(height: 1.5),
            ),
            const SizedBox(height: Space.md),
            ClayButton(
              icon: const Icon(Icons.air_rounded, size: 18),
              onPressed: () => context.push('/coping/breathing'),
              size: ClayButtonSize.medium,
              isFullWidth: true,
              child: Text(l10n.recBreathe),
            ),
          ],
        ),
      );
    }

    final progress = _total == 0 ? 0.0 : 1 - _left / _total;
    final minutes = (_total / 60).ceil();

    return GlassPanel(
      radius: Radii.panel,
      tier: GlassTier.thick,
      padding:
          const EdgeInsets.fromLTRB(Space.lg, Space.xl, Space.lg, Space.lg),
      child: Column(
        children: [
          Text(
            l10n.guidedMinutes(minutes),
            style: AppType.meta(b).copyWith(letterSpacing: 0.6),
          ),
          const SizedBox(height: Space.md),
          Text(
            _done ? l10n.guidedComplete : '$_left',
            style: AppType.stat(b).copyWith(fontSize: _done ? 24 : 52),
          ),
          const SizedBox(height: Space.md),
          ClipRRect(
            borderRadius: Radii.chipR,
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: theme.colorScheme.primaryContainer,
              valueColor: AlwaysStoppedAnimation(theme.colorScheme.primary),
            ),
          ),
          const SizedBox(height: Space.lg),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: ClayButton(
                  icon: Icon(
                    _done
                        ? Icons.check_circle_rounded
                        : _running
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                    size: 20,
                  ),
                  onPressed: _done ? null : _toggle,
                  size: ClayButtonSize.medium,
                  isFullWidth: true,
                  child: Text(
                    _done
                        ? l10n.guidedComplete
                        : _running
                            ? l10n.guidedPause
                            : (_left == _total
                                ? l10n.guidedStart
                                : l10n.guidedResume),
                  ),
                ),
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: ClayButton(
                  icon: const Icon(Icons.replay_rounded, size: 18),
                  onPressed: _restart,
                  variant: ClayButtonVariant.outline,
                  size: ClayButtonSize.medium,
                  isFullWidth: true,
                  child: Text(l10n.guidedRestart),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TextSizeButton extends StatelessWidget {
  const _TextSizeButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GlassIconButton(
      icon: icon,
      size: 40,
      iconSize: 18,
      tooltip: tooltip,
      onTap: onTap,
    );
  }
}
