import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../models/risk_event.dart';
import '../providers/risk_providers.dart';

class RiskScreen extends ConsumerWidget {
  const RiskScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = l10n.localeName;

    final riskAsync = ref.watch(riskEventProvider('current_user'));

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
        title: Text(l10n.riskCheck),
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
      body: riskAsync.when(
        data: (risk) => _RiskView(risk: risk, locale: locale),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(
          child: Text(l10n.unableToLoadRisk),
        ),
      ),
    );
  }
}

class _RiskView extends StatelessWidget {
  const _RiskView({
    required this.risk,
    required this.locale,
  });

  final RiskEvent risk;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClayCard(
            depth: ClayDepth.level2,
            padding: const EdgeInsets.all(24),
            color: risk.riskColor.withValues(alpha: 0.1),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: risk.riskColor.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _riskIcon(risk.riskLevel),
                        size: 30,
                        color: risk.riskColor,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _riskLevelLabel(risk.riskLevel, locale),
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: risk.riskColor,
                            ),
                          ),
                          Text(
                            l10n.riskScoreLabel((risk.riskScore * 100).round()),
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: risk.riskColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  _riskDescription(risk.riskLevel, locale),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (risk.reasons.isNotEmpty) ...[
            Row(
              children: [
                Text(
                  l10n.riskFactors,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  '${risk.reasons.length}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...risk.reasons.map((reason) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _RiskFactorCard(reason: reason, locale: locale),
                )),
          ] else ...[
            ClayCard(
              depth: ClayDepth.level1,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 48,
                    color: ClayTokens.success,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.riskLowTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: ClayTokens.success,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.riskLowSubtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: ClayButton(
                  icon: const Icon(Icons.favorite_rounded, size: 20),
                  onPressed: () => context.push('/craving/log'),
                  variant: ClayButtonVariant.primary,
                  size: ClayButtonSize.large,
                  isFullWidth: true,
                  child: Text(l10n.logCraving),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ClayButton(
                  icon: const Icon(Icons.air_rounded, size: 20),
                  onPressed: () => context.push('/coping'),
                  variant: ClayButtonVariant.outline,
                  size: ClayButtonSize.large,
                  isFullWidth: true,
                  child: Text(l10n.breathingShort),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClayButton(
                  icon: const Icon(Icons.chat_rounded, size: 20),
                  onPressed: () => context.push('/mitr'),
                  variant: ClayButtonVariant.secondary,
                  size: ClayButtonSize.large,
                  isFullWidth: true,
                  child: Text(l10n.mitrTalkTitle),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ClayButton(
                  icon: const Icon(Icons.psychology_rounded, size: 20),
                  onPressed: () => context.push('/assessment'),
                  variant: ClayButtonVariant.outline,
                  size: ClayButtonSize.large,
                  isFullWidth: true,
                  child: Text(l10n.assessmentShort),
                ),
              ),
            ],
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  String _riskLevelLabel(RiskLevel level, String locale) {
    if (locale == 'hi') {
      switch (level) {
        case RiskLevel.low:
          return 'कम जोखिम';
        case RiskLevel.elevated:
          return 'बढ़ा हुआ जोखिम';
        case RiskLevel.high:
          return 'उच्च जोखिम';
        case RiskLevel.critical:
          return 'गंभीर जोखिम';
      }
    }
    switch (level) {
      case RiskLevel.low:
        return 'Low Risk';
      case RiskLevel.elevated:
        return 'Elevated Risk';
      case RiskLevel.high:
        return 'High Risk';
      case RiskLevel.critical:
        return 'Critical Risk';
    }
  }

  String _riskDescription(RiskLevel level, String locale) {
    if (locale == 'hi') {
      switch (level) {
        case RiskLevel.low:
          return 'आपका जोखिम कम है। अपनी स्वस्थ आदतें जारी रखें।';
        case RiskLevel.elevated:
          return 'आपके जोखिम में थोड़ी वृद्धि हुई है। अपनी आदतों पर ध्यान दें।';
        case RiskLevel.high:
          return 'आपका जोखिम उच्च है। कृपया Mitr से बात करें या आकलन करें।';
        case RiskLevel.critical:
          return 'आपका जोखिम गंभीर है। कृपया तुरंत मदद लें - Mitr से बात करें या SOS का उपयोग करें।';
      }
    }
    switch (level) {
      case RiskLevel.low:
        return 'Your risk is low. Keep up the healthy habits.';
      case RiskLevel.elevated:
        return 'Your risk is slightly elevated. Pay attention to your habits.';
      case RiskLevel.high:
        return 'Your risk is high. Consider talking to Mitr or taking an assessment.';
      case RiskLevel.critical:
        return 'Your risk is critical. Please seek help immediately - talk to Mitr or use SOS.';
    }
  }

  IconData _riskIcon(RiskLevel level) {
    switch (level) {
      case RiskLevel.low:
        return Icons.check_circle_rounded;
      case RiskLevel.elevated:
        return Icons.warning_amber_rounded;
      case RiskLevel.high:
        return Icons.warning_rounded;
      case RiskLevel.critical:
        return Icons.dangerous_rounded;
    }
  }
}

class _RiskFactorCard extends StatelessWidget {
  const _RiskFactorCard({
    required this.reason,
    required this.locale,
  });

  final RiskReason reason;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return ClayCard(
      depth: ClayDepth.level1,
      onTap: () => showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(reason.getLabel(locale)),
          content: Text(
            locale == 'hi'
                ? 'यह संकेत हाल के पैटर्न के आधार पर आपके जोखिम स्कोर में योगदान दे रहा है। इसे कम करने के लिए क्रेविंग लॉग करें, ब्रीदिंग एक्सरसाइज करें या Mitr से बात करें।'
                : 'This signal is contributing to your relapse risk score based on recent activity. Logging cravings, doing a breathing exercise, or chatting with Mitr can help lower it.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.okLabel),
            ),
          ],
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: theme.colorScheme.error.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.warning_amber_rounded,
              size: 22,
              color: theme.colorScheme.error,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reason.getLabel(locale),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.error,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.tapForDetails,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
          ),
        ],
      ),
    );
  }
}
