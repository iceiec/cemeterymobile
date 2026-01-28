import 'package:cloud_firestore/cloud_firestore.dart';

class ChatMessage {
  final String id;
  final String userId;
  final String message;
  final bool isUser;
  final String? aiResponse;
  final DateTime timestamp;
  final String createdAt;

  ChatMessage({
    required this.id,
    required this.userId,
    required this.message,
    required this.isUser,
    this.aiResponse,
    required this.timestamp,
    required this.createdAt,
  });

  factory ChatMessage.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    
    return ChatMessage(
      id: doc.id,
      userId: data['userId'] ?? '',
      message: data['message'] ?? '',
      isUser: data['isUser'] ?? false,
      aiResponse: data['aiResponse'],
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      createdAt: data['createdAt'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'message': message,
      'isUser': isUser,
      'aiResponse': aiResponse,
      'timestamp': Timestamp.fromDate(timestamp),
      'createdAt': createdAt,
    };
  }

  ChatMessage copyWith({
    String? id,
    String? userId,
    String? message,
    bool? isUser,
    String? aiResponse,
    DateTime? timestamp,
    String? createdAt,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      message: message ?? this.message,
      isUser: isUser ?? this.isUser,
      aiResponse: aiResponse ?? this.aiResponse,
      timestamp: timestamp ?? this.timestamp,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
