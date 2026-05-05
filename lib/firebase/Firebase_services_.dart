import '../common_functions/common_imports.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Method to fetch user data
  Future<DocumentSnapshot> getUserData(String userId) async {
    return await usercollection.doc(userId).get();
  }

  // Method to add a follower
  Future<void> addFollower(String targetUserId, String followerUserId, String onlineuser,
      Map<String, dynamic> followerData) async {
    usercollection.doc(targetUserId).collection(followerUserId).doc(onlineuser);
  }

  // Method to add a following
  Future<void> addFollowing(
      String userId, String followingUserId, Map<String, dynamic> followingData) async {
    await _firestore
        .collection(NMParameters.users)
        .doc(userId)
        .collection(NMParameters.following)
        .doc(followingUserId)
        .set(followingData);
  }

  // Method to delete a follower
  Future<void> removeFollower(String targetUserId, String followerUserId) async {
    await _firestore
        .collection(NMParameters.users)
        .doc(targetUserId)
        .collection(NMParameters.followers)
        .doc(followerUserId)
        .delete();
  }

  // Method to delete a following
  Future<void> removeFollowing(String userId, String followingUserId) async {
    await _firestore
        .collection(NMParameters.users)
        .doc(userId)
        .collection(NMParameters.following)
        .doc(followingUserId)
        .delete();
  }

  // Method to send a notification
  Future<void> sendNotification(Map<String, dynamic> notificationData) async {
    await _firestore.collection(NMParameters.notifications).add(notificationData);
  }
}
