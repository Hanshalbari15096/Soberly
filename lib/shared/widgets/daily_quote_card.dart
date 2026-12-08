import 'package:flutter/material.dart';

import '../../app/theme/design.dart';
import '../../core/i18n/generated/app_localizations.dart';
import 'glass.dart';

/// A curated bilingual recovery quote entry.
class DailyQuote {
  const DailyQuote({
    required this.en,
    required this.hi,
  });

  final String en;
  final String hi;

  String forLocale(String locale) => locale == 'hi' ? hi : en;
}

/// Offline Quote of the Day card that rotates deterministically by calendar day.
class DailyQuoteCard extends StatelessWidget {
  const DailyQuoteCard({super.key, this.date});

  /// Optional date override for deterministic tests; defaults to today.
  final DateTime? date;

  static const List<DailyQuote> quotes = [
    DailyQuote(
      en: 'One day at a time, every clean choice builds the life you deserve.',
      hi: 'एक समय में एक दिन — आपका हर सही निर्णय आपको एक बेहतर जीवन की ओर ले जाता है।',
    ),
    DailyQuote(
      en: 'Strength does not come from never falling; it comes from rising each time you choose to keep going.',
      hi: 'ताक़त कभी न गिरने से नहीं, बल्कि हर बार उठकर आगे बढ़ने का चुनाव करने से आती है।',
    ),
    DailyQuote(
      en: 'Urges are like waves on the shore — they rise, peak, and pass if you let them.',
      hi: 'लालसा समुद्र की लहर जैसी है — उठती है, चरम पर जाती है और यदि आप धैर्य रखें तो गुजर भी जाती है।',
    ),
    DailyQuote(
      en: 'You do not have to solve the whole year today. You only have to stay steady right now.',
      hi: 'आपको आज पूरे साल की चिंता करने की ज़रूरत नहीं है, बस इसी पल मज़बूत बने रहिए।',
    ),
    DailyQuote(
      en: 'Healing is quiet work: every calm morning and honest check-in counts.',
      hi: 'स्वस्थ होना एक शांत प्रक्रिया है — हर स्वच्छ सुबह और ईमानदार प्रयास मायने रखता है।',
    ),
    DailyQuote(
      en: 'Asking for help is not a step backward; it is how you protect your progress.',
      hi: 'मदद माँगना पीछे हटना नहीं है; यह आपकी प्रगति की रक्षा करने का तरीका है।',
    ),
    DailyQuote(
      en: 'Your past explains where you have been, never where you are allowed to go.',
      hi: 'आपका अतीत सिर्फ़ यह बताता है कि आप कहाँ से आए हैं, यह तय नहीं करता कि आप कहाँ जा सकते हैं।',
    ),
    DailyQuote(
      en: 'Small daily victories quietly reshape your mind, health, and self-trust.',
      hi: 'छोटी-छोटी दैनिक जीतें धीरे-धीरे आपके मन, स्वास्थ्य और आत्मविश्वास को नया आकार देती हैं।',
    ),
    DailyQuote(
      en: 'Pause before reacting: ten slow breaths can turn a hard moment into a safe one.',
      hi: 'प्रतिक्रिया देने से पहले रुकें — दस गहरी साँसें कठिन पल को सुरक्षित बना सकती हैं।',
    ),
    DailyQuote(
      en: 'Be as patient and encouraging with yourself today as you would be with someone you love.',
      hi: 'आज अपने प्रति उतना ही धैर्य और अपनापन रखें, जितना आप किसी प्रियजन के प्रति रखते हैं।',
    ),
    DailyQuote(
      en: 'Clarity returns gradually, and every smoke-free hour gives your body room to recover.',
      hi: 'मन की स्पष्टता धीरे-धीरे लौटती है, और हर नशामुक्त घंटा आपके शरीर को ठीक होने का समय देता है।',
    ),
    DailyQuote(
      en: 'Courage is not the absence of temptation; it is deciding your future matters more.',
      hi: 'साहस का अर्थ लालसा न होना नहीं, बल्कि यह तय करना है कि आपका भविष्य उससे बड़ा है।',
    ),
    DailyQuote(
      en: 'Every honest step forward — no matter how small — breaks an old cycle.',
      hi: 'आगे बढ़ाया गया हर ईमानदार कदम, चाहे कितना भी छोटा हो, पुरानी आदतों की जंजीर तोड़ता है।',
    ),
    DailyQuote(
      en: 'Peace of mind grows in the spaces where you choose health over habit.',
      hi: 'मन की शांति वहीं बढ़ती है जहाँ आप आदत के बजाय अपने स्वास्थ्य को चुनते हैं।',
    ),
    DailyQuote(
      en: 'Today is a fresh page. Protect your energy, lean on your support, and keep moving.',
      hi: 'आज एक नया पन्ना है। अपनी ऊर्जा बचाएँ, अपनों का सहारा लें और आगे बढ़ते रहें।',
    ),
  ];

  /// Returns a deterministic quote for the calendar day of [date].
  static DailyQuote quoteForDate(DateTime date) {
    final day = DateTime.utc(date.year, date.month, date.day);
    final anchor = DateTime.utc(2026, 1, 1);
    final index = day.difference(anchor).inDays.abs() % quotes.length;
    return quotes[index];
  }

  @override
  Widget build(BuildContext context) {
    final b = AppType.brightnessOf(context);
    final l10n = AppLocalizations.of(context)!;
    final t = Tone.fromTheme(context, AccentTone.sand);
    final quote = quoteForDate(date ?? DateTime.now()).forLocale(l10n.localeName);

    return GlassPanel(
      tint: t.fill,
      tintOpacity: b == Brightness.dark ? 0.36 : 0.42,
      padding: const EdgeInsets.all(Space.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.format_quote_rounded, size: 20, color: t.ink),
          const SizedBox(width: Space.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.quoteOfDayTitle,
                  style: AppType.label(b).copyWith(fontSize: 13.5, color: t.ink),
                ),
                const SizedBox(height: 4),
                Text(
                  '“$quote”',
                  style: AppType.bodyMuted(b).copyWith(fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
