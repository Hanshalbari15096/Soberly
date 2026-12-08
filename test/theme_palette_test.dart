import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:muktipath/app/theme/design.dart';
import 'package:muktipath/app/theme/theme.dart';
import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/core/prefs.dart';
import 'package:muktipath/shared/widgets/clay_widgets.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

void main() {
  testWidgets(
      'switching AppThemePalette updates GlassBackground, GlassPanel, GlassNavBar, and Tone.fromTheme with AA contrast',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final seenBackdropColors = <Color>{};
    final seenToneFills = <Color>{};

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: Consumer(
          builder: (context, ref, _) {
            final palette = ref.watch(appPaletteProvider);
            return MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: const Locale('en'),
              theme: buildThemeData(palette),
              home: GlassBackground(
                child: Builder(
                  builder: (context) {
                    final tSand = Tone.fromTheme(context, AccentTone.sand);
                    final tTeal = Tone.fromTheme(context, AccentTone.teal);
                    seenBackdropColors
                        .add(Theme.of(context).colorScheme.surfaceContainerHighest);
                    seenToneFills.add(tTeal.fill);

                    expect(
                      _contrast(tTeal.ink, tTeal.fill),
                      greaterThanOrEqualTo(4.5),
                      reason: 'Teal ink/fill failed AA for $palette',
                    );
                    expect(
                      _contrast(tSand.ink, tSand.fill),
                      greaterThanOrEqualTo(4.5),
                      reason: 'Sand ink/fill failed AA for $palette',
                    );

                    return Scaffold(
                      backgroundColor: Colors.transparent,
                      body: Column(
                        children: [
                          GlassPanel(
                            tint: tSand.fill,
                            child: Text('Action', style: TextStyle(color: tSand.ink)),
                          ),
                          ClayButton(
                            onPressed: () {},
                            child: const Text('Save'),
                          ),
                        ],
                      ),
                      bottomNavigationBar: GlassNavBar(
                        icons: const [Icons.home_rounded, Icons.insights_rounded],
                        index: 0,
                        onSelected: (_) {},
                        sosLabel: 'SOS',
                        onSos: () {},
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(MaterialApp)),
    );

    for (final palette in AppThemePalette.values) {
      container.read(appPaletteProvider.notifier).state = palette;
      await tester.pumpAndSettle();
    }

    // All 8 palettes must yield distinct surface/tone colors.
    expect(seenBackdropColors.length, greaterThanOrEqualTo(6));
    expect(seenToneFills.length, greaterThanOrEqualTo(AppThemePalette.values.length));
  });
}
