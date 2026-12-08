import 'package:drift/drift.dart';
import '../models/chat_message.dart';
import '../models/intent.dart';
import '../../../core/db/database.dart' hide ChatSession;

class ChatRepository {
  ChatRepository(this._db);

  final AppDatabase _db;

  // Session operations
  Future<int> createSession() async {
    return await _db.into(_db.chatSessions).insert(
      ChatSessionsCompanion(
        startedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<ChatSession?> getSession(int id) async {
    final query = _db.select(_db.chatSessions)..where((t) => t.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return ChatSession(
      id: row.id,
      startedAt: row.startedAt,
      endedAt: row.endedAt,
      summary: row.summary,
      messageCount: 0,
    );
  }

  Future<List<ChatSession>> getRecentSessions({int limit = 10}) async {
    final query = _db.select(_db.chatSessions)
      ..orderBy([(t) => OrderingTerm.desc(t.startedAt)])
      ..limit(limit);
    final rows = await query.get();
    return rows.map((row) => ChatSession(
      id: row.id,
      startedAt: row.startedAt,
      endedAt: row.endedAt,
      summary: row.summary,
      messageCount: 0, // TODO: join with chat_history count
    )).toList();
  }

  Future<void> endSession(int id, {String? summary}) async {
    await (_db.update(_db.chatSessions)..where((t) => t.id.equals(id))).write(
      ChatSessionsCompanion(
        endedAt: Value(DateTime.now()),
        summary: Value(summary),
      ),
    );
  }

  // Message operations
  Future<int> addMessage({
    required int sessionId,
    required ChatSender sender,
    required String message,
    Intent? detectedIntent,
    bool isCrisis = false,
  }) async {
    return await _db.into(_db.chatHistory).insert(
      ChatHistoryCompanion(
        sessionId: Value(sessionId),
        sender: Value(sender.name),
        message: Value(message),
        detectedIntent: detectedIntent != null ? Value(detectedIntent.key) : const Value.absent(),
        isCrisis: Value(isCrisis),
        timestamp: Value(DateTime.now()),
      ),
    );
  }

  Future<List<ChatMessage>> getMessages(int sessionId) async {
    final query = _db.select(_db.chatHistory)
      ..where((t) => t.sessionId.equals(sessionId))
      ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]);
    final rows = await query.get();
    return rows.map(_mapRowToMessage).toList();
  }

  Future<int> getMessageCount(int sessionId) async {
    final query = _db.selectOnly(_db.chatHistory)
      ..where(_db.chatHistory.sessionId.equals(sessionId))
      ..addColumns([_db.chatHistory.id.count()]);
    final result = await query.getSingle();
    return result.read(_db.chatHistory.id.count()) ?? 0;
  }

  // Crisis queries
  Future<List<ChatMessage>> getCrisisMessages({int limit = 50}) async {
    final query = _db.select(_db.chatHistory)
      ..where((t) => t.isCrisis.equals(true))
      ..orderBy([(t) => OrderingTerm.desc(t.timestamp)])
      ..limit(limit);
    final rows = await query.get();
    return rows.map(_mapRowToMessage).toList();
  }

  ChatMessage _mapRowToMessage(ChatHistoryData row) => ChatMessage(
    id: row.id,
    sessionId: row.sessionId,
    sender: row.sender == 'user' ? ChatSender.user : ChatSender.mitr,
    message: row.message,
    detectedIntent: row.detectedIntent != null
        ? intentFromKey(row.detectedIntent!)
        : null,
    isCrisis: row.isCrisis,
    timestamp: row.timestamp,
  );
}