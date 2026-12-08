import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/i18n/generated/app_localizations.dart';
import '../../../shared/widgets/motion.dart';
import '../../trackers/providers/tracker_providers.dart';

/// Day One Experience Screen — loads `day-one-v2.html`
/// Showcase daily at first launch or directly from Home screen.
/// As days go on, the streak increases and the HTML canvas fog lifts.
class DayOneScreen extends ConsumerStatefulWidget {
  const DayOneScreen({super.key});

  @override
  ConsumerState<DayOneScreen> createState() => _DayOneScreenState();
}

class _DayOneScreenState extends ConsumerState<DayOneScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..addJavaScriptChannel(
        'FlutterApp',
        onMessageReceived: (JavaScriptMessage message) {
          if (message.message == 'continue' && mounted) {
            context.go('/home');
          }
        },
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (String url) {
            if (mounted) {
              setState(() => _isLoading = false);
              _syncStreakDays();
            }
          },
        ),
      )
      ..loadFlutterAsset('assets/day-one-v2.html');
  }

  void _syncStreakDays() {
    final recovery = ref.read(recoveryStatsProvider).valueOrNull;
    final days = (recovery?.streakDays ?? 0) + 1; // 1-indexed for Day 1
    _controller.runJavaScript('if (window.setAppStreak) { window.setAppStreak($days); }');
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(recoveryStatsProvider, (previous, next) {
      if (next.hasValue) {
        _syncStreakDays();
      }
    });

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),

          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),

          // Top right close / continue button
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Semantics(
                  button: true,
                  label: AppLocalizations.of(context)!.skipToHome,
                  child: PressableScale(
                    child: Material(
                      type: MaterialType.transparency,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(22),
                        onTap: () => context.go('/home'),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 44),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.72),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.35),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  AppLocalizations.of(context)!.skipToHome,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ],
                            ),
                          ),
                        ),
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
