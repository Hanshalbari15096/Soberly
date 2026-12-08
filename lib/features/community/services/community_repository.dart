import '../models/community_content.dart';
import '../../../core/data/data_loader.dart';
import '../../../core/db/database.dart';
import '../../action_plan/providers/action_plan_providers.dart';

class CommunityRepository {
  CommunityRepository(this._db);

  final AppDatabase _db;

  // --- Stories ---

  Future<List<RecoveryStory>> getStories({
    String locale = 'en',
    StoryCategory? category,
    int limit = 20,
  }) async {
    final loader = DataLoader();
    final data = await loader.loadObject(
      'assets/data/community_stories.json',
      fallback: {'stories': []},
    );

    final stories = (data['stories'] as List?) ?? [];
    return stories
        .where((s) =>
            (s['locale'] as String) == locale &&
            (category == null || s['category'] == category.name))
        .take(limit)
        .map((s) => RecoveryStory.fromMap(Map<String, dynamic>.from(s)))
        .toList();
  }

  Future<RecoveryStory?> getStoryById(String id, String locale) async {
    final stories = await getStories(locale: locale, limit: 100);
    try {
      return stories.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  // --- Peer Wisdom ---

  Future<List<PeerWisdom>> getWisdom({
    String locale = 'en',
    String? tag,
    int limit = 20,
  }) async {
    final loader = DataLoader();
    final data = await loader.loadObject(
      'assets/data/peer_wisdom.json',
      fallback: {'wisdom': []},
    );

    final wisdom = (data['wisdom'] as List?) ?? [];
    return wisdom
        .where((w) =>
            (w['locale'] as String) == locale &&
            (tag == null || (w['tags'] as List?)?.contains(tag) == true))
        .take(limit)
        .map((w) => PeerWisdom.fromMap(Map<String, dynamic>.from(w)))
        .toList();
  }

  Future<List<String>> getTags(String locale) async {
    final loader = DataLoader();
    final data = await loader.loadObject(
      'assets/data/peer_wisdom.json',
      fallback: {'wisdom': []},
    );

    final wisdom = (data['wisdom'] as List?) ?? [];
    final tags = <String>{};
    for (final w in wisdom) {
      if ((w['locale'] as String) == locale) {
        tags.addAll((w['tags'] as List?)?.cast<String>() ?? []);
      }
    }
    return tags.toList()..sort();
  }

  // --- Anonymous Pledges ---

  Future<List<AnonymousPledge>> getPledges({
    String locale = 'en',
    int limit = 20,
  }) async {
    final loader = DataLoader();
    final data = await loader.loadObject(
      'assets/data/anonymous_pledges.json',
      fallback: {'pledges': []},
    );

    final pledges = (data['pledges'] as List?) ?? [];
    final seed = pledges
        .where((p) => (p['locale'] as String) == locale)
        .map((p) => AnonymousPledge.fromMap(Map<String, dynamic>.from(p)))
        .toList();

    // Locally authored pledges live in the DB so they survive a restart and
    // are shown newest-first ahead of the bundled seed content.
    final local = await _db.select(_db.pledges).get();
    final mine = local
        .map(
          (p) => AnonymousPledge(
            id: 'local-${p.id}',
            text: p.pledgeText,
            locale: locale,
            createdAt: p.createdAt,
            reactions: const [],
          ),
        )
        .toList()
      ..sort((a, b) {
        final ad = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bd = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bd.compareTo(ad);
      });

    return [...mine, ...seed].take(limit).toList();
  }

  Future<void> addPledge({
    required String text,
    required String locale,
  }) async {
    // Mirrors the pledge into the action plan as a milestone (see
    // `savePledgeWithMilestone`) so the two views never disagree.
    await savePledgeWithMilestone(_db, text);
  }
}