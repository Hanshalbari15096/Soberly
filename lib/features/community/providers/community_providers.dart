import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/community_content.dart';
import '../services/community_repository.dart';
import '../../../core/providers.dart';
import '../../onboarding/screens/persona_screen.dart';

// Repository provider
final communityRepositoryProvider = Provider<CommunityRepository>((ref) {
  return CommunityRepository(ref.watch(appDatabaseProvider));
});

// Current tab provider
final communityTabProvider = StateProvider<int>((ref) => 0);

// Active filters. `null` means "show everything".
final storyCategoryFilterProvider =
    StateProvider<StoryCategory?>((ref) => null);
final wisdomTagFilterProvider = StateProvider<String?>((ref) => null);

/// Whether the walls are narrowed to content written for the user's role.
///
/// The filter is a preference, never a hard cut: when nothing matches, the tab
/// falls back to the full list so the wall is never empty.
final communityPersonaOnlyProvider = StateProvider<bool>((ref) => false);

/// Story categories that speak to the user's role.
Set<StoryCategory> storyCategoriesForPersona(Persona? persona) =>
    switch (persona) {
      Persona.supporter => const {StoryCategory.familySupport},
      Persona.awareness => const {
          StoryCategory.earlyRecovery,
          StoryCategory.professionalHelp,
          StoryCategory.other,
        },
      _ => const {
          StoryCategory.earlyRecovery,
          StoryCategory.longTerm,
          StoryCategory.spiritual,
          StoryCategory.professionalHelp,
        },
    };

/// Wisdom tags for the user's role, or null when tags do not narrow the wall
/// (the awareness path reads everything, since it is about learning).
Set<String>? wisdomTagsForPersona(Persona? persona) => switch (persona) {
      Persona.supporter => const {'family', 'support'},
      Persona.awareness => null,
      _ => const {'cravings', 'mindset', 'relapse', 'honesty'},
    };

// Stories provider
final storiesProvider = FutureProvider.family<List<RecoveryStory>,
    ({String locale, StoryCategory? category})>((ref, params) async {
  final repo = ref.read(communityRepositoryProvider);
  return repo.getStories(locale: params.locale, category: params.category);
});

// Wisdom provider
final wisdomProvider =
    FutureProvider.family<List<PeerWisdom>, ({String locale, String? tag})>(
        (ref, params) async {
  final repo = ref.read(communityRepositoryProvider);
  return repo.getWisdom(locale: params.locale, tag: params.tag);
});

// Tags provider
final wisdomTagsProvider =
    FutureProvider.family<List<String>, String>((ref, locale) async {
  final repo = ref.read(communityRepositoryProvider);
  return repo.getTags(locale);
});

// Pledges provider
final pledgesProvider =
    FutureProvider.family<List<AnonymousPledge>, ({String locale, int limit})>(
        (ref, params) async {
  final repo = ref.read(communityRepositoryProvider);
  return repo.getPledges(locale: params.locale, limit: params.limit);
});

// Add pledge provider
final addPledgeProvider =
    FutureProvider.family<void, ({String text, String locale})>(
        (ref, params) async {
  final repo = ref.read(communityRepositoryProvider);
  await repo.addPledge(text: params.text, locale: params.locale);
});

// Featured content provider (for hero section)
final featuredContentProvider =
    FutureProvider.family<Map<String, dynamic>, String>((ref, locale) async {
  final stories =
      await ref.watch(storiesProvider((locale: locale, category: null)).future);
  final wisdom =
      await ref.watch(wisdomProvider((locale: locale, tag: null)).future);

  return {
    'featuredStory': stories.isNotEmpty ? stories.first : null,
    'featuredWisdom': wisdom.isNotEmpty ? wisdom.first : null,
    'totalStories': stories.length,
    'totalWisdom': wisdom.length,
  };
});
