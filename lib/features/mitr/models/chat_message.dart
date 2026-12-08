import 'package:flutter/foundation.dart';

import './intent.dart';

enum ChatSender { user, mitr }

@immutable
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.sessionId,
    required this.sender,
    required this.message,
    this.detectedIntent,
    this.isCrisis = false,
    required this.timestamp,
  });

  final int id;
  final int sessionId;
  final ChatSender sender;
  final String message;
  final Intent? detectedIntent;
  final bool isCrisis;
  final DateTime timestamp;

  factory ChatMessage.fromMap(Map<String, dynamic> map) => ChatMessage(
    id: map['id'] as int,
    sessionId: map['session_id'] as int,
    sender: map['sender'] == 'user' ? ChatSender.user : ChatSender.mitr,
    message: map['message'] as String,
    detectedIntent: map['detected_intent'] != null
        ? intentFromKey(map['detected_intent'] as String)
        : null,
    isCrisis: (map['is_crisis'] as int?) == 1,
    timestamp: DateTime.parse(map['timestamp'] as String),
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'session_id': sessionId,
    'sender': sender.name,
    'message': message,
    'detected_intent': detectedIntent?.key,
    'is_crisis': isCrisis ? 1 : 0,
    'timestamp': timestamp.toIso8601String(),
  };

  ChatMessage copyWith({
    int? id,
    int? sessionId,
    ChatSender? sender,
    String? message,
    Intent? detectedIntent,
    bool? isCrisis,
    DateTime? timestamp,
  }) => ChatMessage(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    sender: sender ?? this.sender,
    message: message ?? this.message,
    detectedIntent: detectedIntent ?? this.detectedIntent,
    isCrisis: isCrisis ?? this.isCrisis,
    timestamp: timestamp ?? this.timestamp,
  );
}

@immutable
class ChatSession {
  const ChatSession({
    required this.id,
    required this.startedAt,
    this.endedAt,
    this.summary,
    this.messageCount = 0,
  });

  final int id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? summary;
  final int messageCount;

  factory ChatSession.fromMap(Map<String, dynamic> map) => ChatSession(
    id: map['id'] as int,
    startedAt: DateTime.parse(map['started_at'] as String),
    endedAt: map['ended_at'] != null
        ? DateTime.parse(map['ended_at'] as String)
        : null,
    summary: map['summary'] as String?,
    messageCount: map['message_count'] as int? ?? 0,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'started_at': startedAt.toIso8601String(),
    'ended_at': endedAt?.toIso8601String(),
    'summary': summary,
    'message_count': messageCount,
  };
}