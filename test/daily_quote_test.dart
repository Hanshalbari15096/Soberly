import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muktipath/core/i18n/generated/app_localizations.dart';
import 'package:muktipath/shared/widgets/daily_quote_card.dart';

void main() {
  test('DailyQuoteCard rotates through distinct quotes on consecutive days', () {
    final seenEn = <String>{};
    final seenHi = <String>{};
    for (var i = 0; i < DailyQuoteCard.quotes.length; i++) {
      final date = DateTime(2026, 12, 1).add(Duration(days: i));
      final q = DailyQuoteCard.quoteForDate(date);
      seenEn.add(q.forLocale('en'));
      seenHi.add(q.forLocale('hi'));
    }
    expect(seenEn.length, DailyQuoteCard.quotes.length);
    expect(seenHi.length, DailyQuoteCard.quotes.length);
  });

  testWidgets('DailyQuoteCard renders localized Quote of the Day title and quote',
      (tester) async {
    final date = DateTime(2026, 12, 8);
    final expected = DailyQuoteCard.quoteForDate(date).forLocale('en');

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(body: DailyQuoteCard(date: date)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Quote of the Day'), findsOneWidget);
    expect(find.text('“$expected”'), findsOneWidget);
  });
}
