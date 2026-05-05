import '../../common_functions/common_imports.dart';

class DatabaseMethods {
  Future addUserInfoToDB(String userId, Map<String, dynamic> userInfoMap) async {
    return FirebaseFirestore.instance.collection(NMParameters.users).doc(userId).set(userInfoMap);
  }

  Future<Stream<QuerySnapshot>> getUserByUserName(String username) async {
    return FirebaseFirestore.instance
        .collection(NMParameters.users)
        .where(NMParameters.userName, isEqualTo: username)
        .snapshots();
  }

  Future addMessage(
      String chatRoomId, String messageId, Map<String, dynamic> messageInfoMap) async {
    return FirebaseFirestore.instance
        .collection(NMParameters.chatrooms)
        .doc(chatRoomId)
        .collection(NMParameters.chats)
        .doc(messageId)
        .set(messageInfoMap);
  }

  Future<void> updateLastMessageSend(
  String chatRoomId,
  Map<String, dynamic> lastMessageInfoMap,
) async {
  final chatRoomRef =
      FirebaseFirestore.instance.collection(NMParameters.chatrooms).doc(chatRoomId);

  await chatRoomRef.set({
    NMParameters.lastMessage: lastMessageInfoMap[NMParameters.lastMessage],
    NMParameters.lastMessageSendTs:
        lastMessageInfoMap[NMParameters.lastMessageSendTs] ??
            FieldValue.serverTimestamp(),
    NMParameters.lastMessageSendBy:
        lastMessageInfoMap[NMParameters.lastMessageSendBy],
  }, SetOptions(merge: true));
}
  createChatRoom(String chatRoomId, Map<String, dynamic> chatRoomInfoMap) async {
    final snapShot =
        await FirebaseFirestore.instance.collection(NMParameters.chatrooms).doc(chatRoomId).get();

    if (snapShot.exists) {
      // chatroom already exists
      return true;
    } else {
      // chatroom does not exists
      return FirebaseFirestore.instance
          .collection("chatrooms")
          .doc(chatRoomId)
          .set(chatRoomInfoMap);
    }
  }

  Future<Stream<QuerySnapshot>> getChatRoomMessages(chatRoomId) async {
    return FirebaseFirestore.instance
        .collection(NMParameters.chatrooms)
        .doc(chatRoomId)
        .collection(NMParameters.chats)
        .orderBy(NMParameters.ts, descending: true)
        .snapshots();
  }

  Future<Stream<QuerySnapshot>> getChatRooms() async {
    String myUsername = FirebaseAuth.instance.currentUser!.uid;
    return FirebaseFirestore.instance
        .collection(NMParameters.chatrooms)
        .orderBy(NMParameters.lastMessageSendTs, descending: true)
        .where(NMParameters.users, arrayContains: myUsername)
        .snapshots();
  }

  Future getUserInfo(String username) async {
    return await FirebaseFirestore.instance.collection(NMParameters.users).doc(username).get();
  }
}
