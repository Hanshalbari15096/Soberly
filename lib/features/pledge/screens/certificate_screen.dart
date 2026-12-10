import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../core/prefs.dart';

class CertificateScreen extends ConsumerStatefulWidget {
  final String pledgeText;

  const CertificateScreen({super.key, required this.pledgeText});

  @override
  ConsumerState<CertificateScreen> createState() => _CertificateScreenState();
}

class _CertificateScreenState extends ConsumerState<CertificateScreen> {
  final GlobalKey _certificateKey = GlobalKey();
  bool _isGenerating = false;

  Future<void> _shareCertificate() async {
    setState(() => _isGenerating = true);

    try {
      final RenderRepaintBoundary boundary =
          _certificateKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/soberly_certificate_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(pngBytes);

      final l10n = AppLocalizations.of(context)!;
      await Share.shareXFiles(
        [XFile(file.path)],
        text: l10n.certificateShareText,
        subject: l10n.certificateShareSubject,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context)!.certificateFailedShare('$e'),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  Future<void> _saveToGallery() async {
    setState(() => _isGenerating = true);

    try {
      final RenderRepaintBoundary boundary =
          _certificateKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/soberly_certificate_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(pngBytes);

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.certificateSaved),
            action: SnackBarAction(
              label: l10n.shareLabel,
              onPressed: _shareCertificate,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context)!.certificateFailedSave('$e'),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isGenerating = false);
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
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Row(
                children: [
                  ClayButton(
                    icon: const Icon(Icons.arrow_back_rounded, size: 20),
                    semanticLabel: l10n.backLabel,
                    onPressed: () => context.go('/home'),
                    variant: ClayButtonVariant.ghost,
                    size: ClayButtonSize.small,
                    padding: const EdgeInsets.all(8),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.shareCertificate,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Certificate
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: RepaintBoundary(
                  key: _certificateKey,
                  child: _CertificateCard(
                    pledgeText: widget.pledgeText.isNotEmpty
                        ? widget.pledgeText
                        : (ref.read(sharedPreferencesProvider).getString(PrefKeys.pledgeText) ?? ''),
                    pledgeDate: DateTime.tryParse(
                          ref.read(sharedPreferencesProvider).getString(PrefKeys.pledgeDate) ?? '',
                        ) ??
                        DateTime.now(),
                  ),
                ),
              ),
            ),

            // Action buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                children: [
                  ClayButton(
                    icon: _isGenerating
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: theme.colorScheme.onPrimary,
                            ),
                          )
                        : const Icon(Icons.share_rounded, size: 20),
                    onPressed: _isGenerating ? null : _shareCertificate,
                    variant: ClayButtonVariant.primary,
                    size: ClayButtonSize.large,
                    isFullWidth: true,
                    child: Text(l10n.shareCertificate),
                  ),
                  const SizedBox(height: 12),
                  ClayButton(
                    icon: const Icon(Icons.download_rounded, size: 20),
                    onPressed: _isGenerating ? null : _saveToGallery,
                    variant: ClayButtonVariant.outline,
                    size: ClayButtonSize.large,
                    isFullWidth: true,
                    child: Text(l10n.certificateSaveToDevice),
                  ),
                  const SizedBox(height: 12),
                  ClayButton(
                    icon: const Icon(Icons.home_rounded, size: 20),
                    onPressed: () => context.go('/home'),
                    variant: ClayButtonVariant.ghost,
                    size: ClayButtonSize.medium,
                    isFullWidth: true,
                    child: Text(l10n.goToHomeLabel),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CertificateCard extends StatelessWidget {
  final String pledgeText;
  final DateTime pledgeDate;

  const _CertificateCard({
    required this.pledgeText,
    required this.pledgeDate,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final dateStr = DateFormat('dd MMMM yyyy').format(pledgeDate);

    return ClayCard(
      depth: ClayDepth.level2,
      padding: const EdgeInsets.all(32),
      color: isDark ? const Color(0xFF1E2426) : ClayTokens.surface,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top decoration
          Container(
            width: 60,
            height: 4,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [theme.colorScheme.primary, theme.colorScheme.secondary],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          const SizedBox(height: 24),

          // Logo
          ClayAvatar(
            radius: 40,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Icon(
              Icons.route_rounded,
              size: 32,
              color: theme.colorScheme.primary,
            ),
          ),

          const SizedBox(height: 16),

          // App name
          Text(
            AppLocalizations.of(context)!.appTitle,
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.primary,
              letterSpacing: -0.5,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            AppLocalizations.of(context)!.appTagline,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 24),

          // Divider
          Container(
            width: 80,
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  ClayTokens.clayDark.withValues(alpha: 0.3),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Certificate title
          Text(
            'Certificate of Commitment',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),

          Text(
            'Digital Pledge for a Drug-Free Life',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 24),

          // Pledge text
          ClayCard(
            depth: ClayDepth.inset,
            padding: const EdgeInsets.all(20),
            color: ClayTokens.primaryContainer.withValues(alpha: 0.5),
            child: Text(
              '"$pledgeText"',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontStyle: FontStyle.italic,
                height: 1.6,
                color: ClayTokens.primary,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 24),

          // Date
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.calendar_today_rounded,
                size: 16,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              const SizedBox(width: 8),
              Text(
                'Pledged on $dateStr',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Bottom decoration
          Container(
            width: 100,
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  ClayTokens.accent,
                  Colors.transparent,
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Footer
          Text(
            'Your data stays on your device. 100% offline. ✓',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),

          Text(
            'Soberly — Your Path to Freedom',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}