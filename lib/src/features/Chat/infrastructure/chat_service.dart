import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:soulee/src/features/Chat/domain/models/message_model.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> createRoom(String userBId) async {
    var curentUser = await AuthRepository().getCurrentUserData();
    String userAId = curentUser!.uuid;
    List<String> sortedIds = [userAId, userBId]..sort();
    final chatId = '${sortedIds[0]}_${sortedIds[1]}';
    final chatRef = _firestore.collection('chats').doc(chatId);

    final chatDoc = await chatRef.get();
    if (!chatDoc.exists) {
      await chatRef.set({
        'participants': sortedIds,
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessage': null,
        'lastUpdated': FieldValue.serverTimestamp(),
      });
    }

    return chatId;
  }

  /// Sends a message in a given chat room
  Future<void> sendMessage({required String chatId, required MessageModel message}) async {
    final messageRef = _firestore.collection('chats').doc(chatId).collection('messages').doc(message.id);

    await messageRef.set(message.toMap());

    await _firestore.collection('chats').doc(chatId).update({
      'lastMessage': message.content ?? message.mediaUrl ?? '',
      'lastUpdated': FieldValue.serverTimestamp(),
    });

    await _sendFCMToChat(chatId, message);
  }

  /// Fetch messages in real-time
  Stream<List<MessageModel>> getMessages(String chatId) {
    return _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => MessageModel.fromMap(doc.id, doc.data())).toList());
  }

  /// Mark message as seen by a user
  Future<void> markMessageSeen(String chatId, String messageId, String userId) async {
    final messageRef = _firestore.collection('chats').doc(chatId).collection('messages').doc(messageId);

    await messageRef.update({
      'seenBy': FieldValue.arrayUnion([userId]),
    });
  }

  /// Add a reaction to a message
  Future<void> addReaction(String chatId, String messageId, String userId, String reaction) async {
    final messageRef = _firestore.collection('chats').doc(chatId).collection('messages').doc(messageId);

    await messageRef.update({'reactions.$userId': reaction});
  }

  /// Send a Firebase Cloud Messaging (FCM) notification
  Future<void> _sendFCMToChat(String chatId, MessageModel message) async {
    // Implement your FCM token logic here
    // This is a placeholder
    List<String> userTokens = await _getUserTokens(chatId, excludeUserId: message.senderId);

    for (String token in userTokens) {
      await FirebaseMessaging.instance.sendMessage(
        to: token,
        data: {'chatId': chatId, 'senderId': message.senderId, 'message': message.content ?? message.mediaUrl ?? ''},
      );
    }
  }

  /// Placeholder for fetching FCM tokens of chat participants
  Future<List<String>> _getUserTokens(String chatId, {required String excludeUserId}) async {
    final chatDoc = await _firestore.collection('chats').doc(chatId).get();
    List<String> participants = List<String>.from(chatDoc.data()?['participants'] ?? []);
    participants.remove(excludeUserId);

    List<String> tokens = [];
    for (String userId in participants) {
      final userDoc = await _firestore.collection('users').doc(userId).get();
      final token = userDoc.data()?['fcmToken'];
      if (token != null) tokens.add(token);
    }
    return tokens;
  }
}
