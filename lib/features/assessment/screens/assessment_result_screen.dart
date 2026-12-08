import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';

class AssessmentResultScreen extends ConsumerWidget {
  const AssessmentResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final extra = GoRouterState.of(context).extra as Map<String, dynamic>? ??
        {'score': 0, 'band': {'label_en': 'Unknown', 'tone': 'low'}};

    final score = (extra['score'] as int?) ?? 0;
    final band = extra['band'] as Map<String, dynamic>? ??
        {'label_en': 'Unknown', 'tone': 'low'};
    final label = (l10n.localeName == 'hi'
            ? band['label_hi']
            : band['label_en']) as String? ??
        band['label_en'] as String? ??
        'Unknown';
    final tone = (band['tone'] as String?) ?? 'low';

    Color bandColor;
    switch (tone) {
      case 'moderate':
        bandColor = ClayTokens.accent;
        break;
      case 'high':
        bandColor = ClayTokens.sos;
        break;
      case 'dependence':
        bandColor = ClayTokens.sos;
        break;
      default:
        bandColor = ClayTokens.success;
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    ClayButton(
                      icon: const Icon(Icons.close_rounded, size: 20),
                      semanticLabel: l10n.closeLabel,
                      onPressed: () => context.go('/home'),
                      variant: ClayButtonVariant.ghost,
                      size: ClayButtonSize.small,
                      padding: const EdgeInsets.all(8),
                      child: const SizedBox.shrink(),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Center(
                        child: Text(
                          l10n.whoAssessTitle,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Score ring
              Center(
                child: Column(
                  children: [
                    ClayProgressRing(
                      progress: (score / 24).clamp(0.0, 1.0),
                      size: 160,
                      strokeWidth: 14,
                      progressColor: bandColor,
                      backgroundColor: bandColor.withValues(alpha: 0.15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$score',
                            style: theme.textTheme.displayLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: bandColor,
                            ),
                          ),
                          Text(
                            l10n.scoreLabel,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: bandColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
                        border: Border.all(color: bandColor, width: 2),
                      ),
                      child: Text(
                        label,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: bandColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Guidance
              ClayCard(
                depth: ClayDepth.level1,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.whatThisMeans,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _guidance(tone, l10n.localeName),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Disclaimer
              ClayCard(
                depth: ClayDepth.inset,
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: ClayTokens.sos,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.assessmentDisclaimer,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Next steps
              ClayButton(
                icon: const Icon(Icons.local_hospital_rounded, size: 20),
                onPressed: () => context.push('/centres'),
                variant: ClayButtonVariant.outline,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(l10n.findCentres),
              ),
              const SizedBox(height: 12),
              ClayButton(
                icon: const Icon(Icons.psychology_rounded, size: 20),
                onPressed: () => context.push('/mitr'),
                variant: ClayButtonVariant.primary,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(l10n.mitrTalkTitle),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  String _guidance(String tone, String locale) {
    final isHi = locale == 'hi';
    switch (tone) {
      case 'low':
        return isHi
            ? 'आपका स्कोर न्यून जोखिम दर्शाता है। यह एक अच्छा संकेत है। अपनी प्रगति को जारी रखें और Mitr से बात करते रहें।'
            : 'Your score indicates low risk. That\'s a great sign. Keep tracking your progress and stay connected with Mitr.';
      case 'moderate':
        return isHi
            ? 'आपका स्कोर मध्यम जोखिम दर्शाता है। कृपया एक पेशेवर से बात करने पर विचार करें। Mitr या हमारे केंद्र लोकेटर आपकी मदद कर सकते हैं।'
            : 'Your score indicates moderate risk. Consider speaking with a professional. Mitr or our centre locator can help.';
      case 'high':
        return isHi
            ? 'आपका स्कोर उच्च जोखिम दर्शाता है। हम दृढ़ता से एक पेशेवर से संपर्क करने की सलाह देते हैं। नीचे दिए गए केंद्र लोकेटर या SOS का उपयोग करें।'
            : 'Your score indicates high risk. We strongly recommend contacting a professional. Use the centre locator or SOS below.';
      case 'dependence':
        return isHi
            ? 'आपका स्कोर निर्भरता-स्तरीय उपयोग दर्शाता है। कृपया तुरंत सहायता लें — आप अकेले नहीं हैं। SOS या केंद्र लोकेटर का उपयोग करें।'
            : 'Your score indicates dependence-level use. Please seek help immediately — you are not alone. Use SOS or the centre locator.';
      default:
        return isHi
            ? 'अपनी यात्रा जारी रखें।'
            : 'Continue your journey.';
    }
  }
}
