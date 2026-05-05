import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:naturalbornfoolmobile/services/chat/chat_api_service.dart';
import 'package:naturalbornfoolmobile/view/home/chat_page.dart';

import '../../variables.dart';

class ChatSearchBar extends SearchDelegate {
  ChatSearchBar()
      : super(
          searchFieldLabel: "Search",
          searchFieldStyle: GoogleFonts.poppins(
            fontSize: 18.0,
            fontWeight: FontWeight.w400,
          ),
        );

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: const Icon(CupertinoIcons.multiply_circle_fill),
        color: Colors.black,
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        Get.back();
      },
      icon: const Icon(CupertinoIcons.back),
      color: Colors.black,
    );
  }

  getChatRoomIdByUsernames(String a, String b) {
    if (a.substring(0, 1).codeUnitAt(0) > b.substring(0, 1).codeUnitAt(0)) {
      // ignore: unnecessary_string_escapes
      return "$b\_$a";
    } else {
      // ignore: unnecessary_string_escapes
      return "$a\_$b";
    }
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    late Future<QuerySnapshot> searchresult;
    bool isResult = false;
    if (query.isNotEmpty) {
      var users = usercollection.where('userName', isGreaterThanOrEqualTo: "@" + query).get();
      searchresult = users;
      isResult = true;
    }

    return (!isResult)
        ? Center(
            child: Text(
              "Search for natural born fools....",
              style: GoogleFonts.poppins(fontSize: 20),
            ),
          )
        : FutureBuilder(
            future: searchresult,
            builder: (BuildContext context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return SafeArea(
                child: ListView.builder(
                  itemCount: (snapshot.data as dynamic).docs.length,
                  itemBuilder: (BuildContext context, int index) {
                    DocumentSnapshot user = (snapshot.data as dynamic).docs[index];
                    String onlineUser = FirebaseAuth.instance.currentUser!.uid;
                    return InkWell(
                      onTap: () async {
                        var chatRoomId = getChatRoomIdByUsernames(onlineUser, user.id);
                        Map<String, dynamic> chatRoomInfoMap = {
                          "users": [onlineUser, user.id]
                        };
                        DatabaseMethods().createChatRoom(chatRoomId, chatRoomInfoMap);
                        var userName = await (user.data() as dynamic)["userName"];
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatScreen(user.id, userName),
                          ),
                        );
                      },
                      child: ListTile(
                        leading: const Icon(
                          Icons.search,
                          color: Colors.black,
                        ),
                        trailing: CircleAvatar(
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage((user.data() as dynamic)['profilePic']),
                        ),
                        title: Text(
                          (user.data() as dynamic)['userName'],
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
  }

  @override
  Widget buildResults(BuildContext context) {
    late Future<QuerySnapshot> searchresult;
    bool isResult = false;

    if (query.isNotEmpty) {
      var users =
          usercollection.where('userName', isGreaterThanOrEqualTo: "@" + query.toString()).get();
      searchresult = users;
      isResult = true;
    }

    return (!isResult)
        ? Center(
            child: Text(
              "Search for natural born fools....",
              style: mystyle(25),
            ),
          )
        : FutureBuilder(
            future: searchresult,
            builder: (BuildContext context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return ListView.builder(
                itemCount: (snapshot.data as dynamic).docs.length,
                itemBuilder: (BuildContext context, int index) {
                  DocumentSnapshot user = (snapshot.data as dynamic).docs[index];
                  String onlineUser = FirebaseAuth.instance.currentUser!.uid;
                  return InkWell(
                    onTap: () {
                      var chatRoomId = getChatRoomIdByUsernames(onlineUser, user.id);
                      Map<String, dynamic> chatRoomInfoMap = {
                        "users": [onlineUser, user.id]
                      };
                      DatabaseMethods().createChatRoom(chatRoomId, chatRoomInfoMap);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ChatScreen(user.id, (user.data() as dynamic)["userName"]),
                        ),
                      );
                    },
                    child: ListTile(
                      leading: const Icon(
                        Icons.search,
                        color: Colors.black,
                      ),
                      trailing: CircleAvatar(
                        backgroundColor: Colors.white,
                        backgroundImage: NetworkImage((user.data() as dynamic)['profilePic']),
                      ),
                      title: Text(
                        (user.data() as dynamic)['userName'],
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
  }
}
