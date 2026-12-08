import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';

class OnboardingSlidesScreen extends ConsumerStatefulWidget {
  const OnboardingSlidesScreen({super.key});

  @override
  ConsumerState<OnboardingSlidesScreen> createState() => _OnboardingSlidesScreenState();
}

class _OnboardingSlidesScreenState extends ConsumerState<OnboardingSlidesScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_SlideData> _slides = [
    _SlideData(
      title: 'All-in-One Recovery Companion',
      description: 'Track your sobriety streak, money saved, cravings, and nicotine-free milestones — all in one place, completely offline.',
      icon: Icons.track_changes_rounded,
      color: ClayTokens.primary,
    ),
    _SlideData(
      title: 'WHO-Standard Self Assessment',
      description: 'Take the ASSIST or AUDIT screening to understand your risk level. Get clear guidance on next steps — no diagnosis, just facts.',
      icon: Icons.assignment_rounded,
      color: ClayTokens.accent,
    ),
    _SlideData(
      title: 'Your Privacy is Absolute',
      description: 'Everything stays on your phone. No accounts, no cloud sync, no analytics. Your health data never leaves your device.',
      icon: Icons.lock_rounded,
      color: ClayTokens.success,
    ),
    _SlideData(
      title: 'AI Companion "Mitr"',
      description: 'Chat with Mitr for craving support, motivation, and coping strategies. Works offline with smart responses, gets smarter online.',
      icon: Icons.psychology_rounded,
      color: ClayTokens.primary,
    ),
    _SlideData(
      title: 'Emergency Help in One Tap',
      description: 'Persistent SOS button calls national helplines (1800-11-0031, 14416) instantly. Pre-load emergency contacts too.',
      icon: Icons.emergency_rounded,
      color: ClayTokens.sos,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else {
      context.go('/intake');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => context.go('/intake'),
                    child: Text(
                      'Skip',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final slide = _slides[index];
                  return _SlideWidget(slide: slide);
                },
              ),
            ),

            // Progress indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_slides.length, (index) {
                final isActive = index == _currentPage;
                final reduceMotion =
                    MediaQuery.maybeDisableAnimationsOf(context) ?? false;
                return AnimatedContainer(
                  duration: reduceMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isActive
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outline.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
                  ),
                );
              }),
            ),

            const SizedBox(height: 24),

            // Continue / Get Started button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ClayButton(
                onPressed: _nextPage,
                variant: ClayButtonVariant.primary,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(_currentPage == _slides.length - 1
                    ? l10n.continueButton
                    : 'Next'),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _SlideWidget extends StatelessWidget {
  const _SlideWidget({required this.slide});

  final _SlideData slide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration area
          ClayAvatar(
            radius: 72,
            backgroundColor: slide.color.withValues(alpha: 0.15),
            child: Icon(
              slide.icon,
              size: 56,
              color: slide.color,
            ),
          ),

          const SizedBox(height: 40),

          // Title
          Text(
            slide.title,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          // Description
          Text(
            slide.description,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _SlideData {
  const _SlideData({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
}