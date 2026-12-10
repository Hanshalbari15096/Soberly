import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../core/prefs.dart';

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  /// Applies the language immediately (so the screen re-renders in it) and
  /// persists the choice for the next launch.
  void _select(WidgetRef ref, Locale locale) {
    ref.read(localeProvider.notifier).state = locale;
    unawaited(
      ref
          .read(sharedPreferencesProvider)
          .setString(PrefKeys.localeCode, locale.languageCode),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight - 32),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
              const SizedBox(height: 40),

              // Logo / App name
              Center(
                child: Column(
                  children: [
                    ClayAvatar(
                      radius: 48,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/app_logo.png',
                          width: 96,
                          height: 96,
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.medium,
                          semanticLabel: l10n.appTitle,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      l10n.appTitle,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.primary,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.appTagline,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 48),

              // Language selection prompt
              Text(
                l10n.selectLanguage,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'अपनी भाषा चुनें / Choose your language / તમારી ભાષા પસંદ કરો',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              // Language cards
              _LanguageCard(
                code: 'hi',
                name: l10n.langHindi,
                nativeName: 'हिन्दी',
                flag: '🇮🇳',
                isSelected: ref.watch(localeProvider).languageCode == 'hi',
                onTap: () => _select(ref, const Locale('hi', 'IN')),
              ),
              const SizedBox(height: 16),
              _LanguageCard(
                code: 'en',
                name: l10n.langEnglish,
                nativeName: 'English',
                flag: '🇺🇸',
                isSelected: ref.watch(localeProvider).languageCode == 'en',
                onTap: () => _select(ref, const Locale('en', 'US')),
              ),
              const SizedBox(height: 16),
              _LanguageCard(
                code: 'gu',
                name: l10n.langGujarati,
                nativeName: 'ગુજરાતી',
                flag: '🇮🇳',
                isSelected: ref.watch(localeProvider).languageCode == 'gu',
                onTap: () => _select(ref, const Locale('gu', 'IN')),
              ),

              const Spacer(),

              // Continue button
              ClayButton(
                onPressed: () => context.go('/persona'),
                variant: ClayButtonVariant.primary,
                size: ClayButtonSize.large,
                isFullWidth: true,
                child: Text(l10n.continueButton),
              ),

              const SizedBox(height: 24),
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

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.code,
    required this.name,
    required this.nativeName,
    required this.flag,
    required this.isSelected,
    required this.onTap,
  });

  final String code;
  final String name;
  final String nativeName;
  final String flag;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ClayCard(
      depth: isSelected ? ClayDepth.level2 : ClayDepth.level1,
      onTap: onTap,
      padding: const EdgeInsets.all(20),
      color: isSelected ? theme.colorScheme.primaryContainer : null,
      child: Row(
        children: [
          // Flag + native name
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(ClayTokens.radiusMedium),
            ),
            child: Center(
              child: Text(
                flag,
                style: const TextStyle(fontSize: 24),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Language info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nativeName,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isSelected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  name,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          // Selection indicator
          AnimatedContainer(
            duration: (MediaQuery.maybeDisableAnimationsOf(context) ?? false)
                ? Duration.zero
                : const Duration(milliseconds: 200),
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color:
                  isSelected ? theme.colorScheme.primary : Colors.transparent,
              border: Border.all(
                color: isSelected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outline.withValues(alpha: 0.4),
                width: 2,
              ),
              shape: BoxShape.circle,
            ),
            child: isSelected
                ? Icon(
                    Icons.check,
                    size: 18,
                    color: theme.colorScheme.onPrimary,
                  )
                : null,
          ),
        ],
      ),
    );
  }
}