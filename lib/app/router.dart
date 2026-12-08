import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/onboarding/onboarding.dart';
import '../features/pledge/pledge.dart';
import '../features/home/home.dart';
import '../features/sos/sos.dart';
import '../features/craving/craving.dart';
import '../features/assessment/assessment.dart';
import '../features/locator/locator.dart';
import '../features/mitr/mitr.dart';
import '../features/trackers/trackers.dart';
import '../features/community/community.dart';
import '../features/library/library.dart';
import '../features/risk/risk.dart';
import '../features/settings/settings.dart';
import '../features/day_one/screens/day_one_screen.dart';
import '../features/onboarding/screens/intake_screen.dart';
import '../features/action_plan/screens/action_plan_screen.dart';
import '../features/action_plan/screens/cost_benefit_screen.dart';
import '../features/journal/screens/journal_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../core/prefs.dart';

/// Routes that belong to the first-run flow.
const _onboardingRoutes = {
  '/language',
  '/persona',
  '/onboarding',
  '/intake',
  '/privacy',
};

final routerProvider = Provider<GoRouter>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return GoRouter(
    initialLocation: '/language',
    redirect: (context, state) {
      final onboarded = prefs.getBool(PrefKeys.onboardingCompleted) ?? false;
      final pledged = prefs.getBool(PrefKeys.pledgeTaken) ?? false;
      final location = state.matchedLocation;
      final onOnboardingRoute = _onboardingRoutes.contains(location);

      // Emergency SOS is always accessible, even before onboarding completes.
      if (location == '/sos') return null;

      // First launch: everything routes back to language selection.
      if (!onboarded) {
        return onOnboardingRoute ? null : '/language';
      }
      // Onboarded but no pledge yet: the pledge is the only allowed detour.
      if (!pledged) {
        return location == '/pledge' ? null : '/pledge';
      }
      // Returning user: go straight to Home so craving/SOS actions stay within
      // a single tap; Daily Journey stays reachable from the Home card.
      if (onOnboardingRoute || location == '/pledge') {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/day-one',
        name: 'day-one',
        builder: (context, state) => const DayOneScreen(),
      ),
      GoRoute(
        path: '/language',
        name: 'language',
        builder: (context, state) => const LanguageScreen(),
      ),
      GoRoute(
        path: '/persona',
        name: 'persona',
        builder: (context, state) => const PersonaScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingSlidesScreen(),
      ),
      GoRoute(
        path: '/intake',
        name: 'intake',
        builder: (context, state) => const IntakeScreen(),
      ),
      GoRoute(
        path: '/privacy',
        name: 'privacy',
        builder: (context, state) => const PrivacyScreen(),
      ),
      GoRoute(
        path: '/pledge',
        name: 'pledge',
        builder: (context, state) => const PledgeScreen(),
      ),
      GoRoute(
        path: '/certificate',
        name: 'certificate',
        builder: (context, state) {
          final text = state.extra as String? ?? '';
          return CertificateScreen(pledgeText: text);
        },
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/sos',
        name: 'sos',
        builder: (context, state) => const SosScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/craving/log',
        name: 'craving-log',
        builder: (context, state) => const CravingLogScreen(),
      ),
      GoRoute(
        path: '/coping',
        name: 'coping',
        builder: (context, state) => const CopingScreen(),
      ),
      GoRoute(
        path: '/coping/breathing',
        name: 'coping-breathing',
        builder: (context, state) => const BreathingSessionScreen(),
      ),
      GoRoute(
        path: '/coping/grounding',
        name: 'coping-grounding',
        builder: (context, state) => const GroundingSessionScreen(),
      ),
      GoRoute(
        path: '/coping/urge-surfing',
        name: 'coping-urge-surfing',
        builder: (context, state) => const UrgeSurfingSessionScreen(),
      ),
      GoRoute(
        path: '/action-plan',
        name: 'action-plan',
        builder: (context, state) => const ActionPlanScreen(),
      ),
      GoRoute(
        path: '/cost-benefit',
        name: 'cost-benefit',
        builder: (context, state) => const CostBenefitScreen(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/journal',
        name: 'journal',
        builder: (context, state) => const JournalScreen(),
      ),
      GoRoute(
        path: '/assessment',
        name: 'assessment',
        builder: (context, state) => const AssessmentScreen(),
      ),
      GoRoute(
        path: '/assessment/result',
        name: 'assessment-result',
        builder: (context, state) => const AssessmentResultScreen(),
      ),
      GoRoute(
        path: '/centres',
        name: 'centres',
        builder: (context, state) => const LocatorScreen(),
      ),
      GoRoute(
        path: '/mitr',
        name: 'mitr',
        builder: (context, state) => const ChatScreen(),
      ),
      GoRoute(
        path: '/trackers',
        name: 'trackers',
        builder: (context, state) => const TrackerDashboardScreen(),
      ),
      GoRoute(
        path: '/nicotine/log',
        name: 'nicotine-log',
        builder: (context, state) => const TrackerDashboardScreen(),
      ),
      GoRoute(
        path: '/community',
        name: 'community',
        builder: (context, state) => const CommunityScreen(),
      ),
      GoRoute(
        path: '/community/story/:id',
        name: 'story-detail',
        builder: (context, state) {
          final story = state.extra;
          if (story is! RecoveryStory) return const CommunityScreen();
          return StoryDetailScreen(story: story);
        },
      ),
      GoRoute(
        path: '/community/wisdom/:id',
        name: 'wisdom-detail',
        builder: (context, state) {
          final wisdom = state.extra;
          if (wisdom is! PeerWisdom) return const CommunityScreen();
          return WisdomDetailScreen(wisdom: wisdom);
        },
      ),
      GoRoute(
        path: '/community/pledge/new',
        name: 'new-pledge',
        builder: (context, state) => const NewPledgeScreen(),
      ),
      GoRoute(
        path: '/library',
        name: 'library',
        builder: (context, state) => const LibraryScreen(),
      ),
      GoRoute(
        path: '/library/detail/:id',
        name: 'library-detail',
        builder: (context, state) {
          final item = state.extra;
          if (item is! ContentItem) return const LibraryScreen();
          return ContentDetailScreen(item: item);
        },
      ),
      GoRoute(
        path: '/risk',
        name: 'risk',
        builder: (context, state) => const RiskScreen(),
      ),
    ],
  );
});
