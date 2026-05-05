import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:naturalbornfoolmobile/view/home/profile_page.dart';

import '../../variables.dart';

class SearchBarCustom extends SearchDelegate {
  SearchBarCustom()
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

  @override
  Widget buildSuggestions(BuildContext context) {
    late Future<QuerySnapshot> searchresult;
    bool isResult = false;
    String type = "";
    if (query.contains('@')) {
      type = "username";
    } else if (query.contains('#')) {
      type = "hashtag";
    } else {
      type = "name";
    }
    Future<QuerySnapshot<Map<String, dynamic>>> users;
    if (query.isNotEmpty) {
      if (type == "username") {
        users = usercollection.where('userName', isGreaterThanOrEqualTo: query).get();
      } else if (type == "hashtag") {
        users = hashtagcollection.where('hashtag', isGreaterThanOrEqualTo: query).get();
      } else {
        users = usercollection.where('name', isGreaterThanOrEqualTo: query).get();
      }
      searchresult = users;
      isResult = true;
    }

    return (!isResult)
        ? Center(
            child: Text(
              "Search for natural born fools....\n use '@' for username\n '#' for hashtags",
              style: GoogleFonts.poppins(fontSize: 18),
              textAlign: TextAlign.center,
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
                    return InkWell(
                      onTap: () {
                        (type == "hashtag")
                            ? Get.toNamed(
                                '/hashtag',
                                parameters: {
                                  "hashtag": (user.data() as dynamic)["hashtag"],
                                  "description": (user.data() as dynamic)["description"],
                                  "vid": (user.data() as dynamic)["id"],
                                },
                              )
                            : Navigator.push(context,
                                MaterialPageRoute(builder: (context) => ProfilePage(user.id)));
                      },
                      child: ListTile(
                        leading: const Icon(
                          Icons.search,
                          color: Colors.black,
                        ),
                        trailing: CircleAvatar(
                          backgroundColor: Colors.white,
                          backgroundImage: (type == "hashtag")
                              ? null
                              : NetworkImage((user.data() as dynamic)['profilePic']),
                        ),
                        title: Text(
                          (type == "hashtag")
                              ? (user.data() as dynamic)['hashtag']
                              : (user.data() as dynamic)['userName'],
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
    String type = "";
    if (query.contains('@')) {
      type = "username";
    } else if (query.contains('#')) {
      type = "hashtag";
    } else {
      type = "name";
    }
    Future<QuerySnapshot<Map<String, dynamic>>> users;
    if (query.isNotEmpty) {
      if (type == "username") {
        users = usercollection.where('userName', isGreaterThanOrEqualTo: query).get();
      } else if (type == "hashtag") {
        users = hashtagcollection.where('hashtag', isGreaterThanOrEqualTo: query).get();
      } else {
        users = usercollection.where('name', isGreaterThanOrEqualTo: query).get();
      }
      searchresult = users;
      isResult = true;
    }

    return (!isResult)
        ? Center(
            child: Text(
              "Search for natural born fools....\n use '@' for username\n '#' for hashtags",
              style: GoogleFonts.poppins(fontSize: 18),
              textAlign: TextAlign.center,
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
                  return InkWell(
                    onTap: () {
                      (type == "hashtag")
                          ? Get.toNamed(
                              '/hashtag',
                              parameters: {
                                "hashtag": (user.data() as dynamic)["hashtag"],
                                "description": (user.data() as dynamic)["description"],
                                "vid": (user.data() as dynamic)["id"],
                              },
                            )
                          : Navigator.push(context,
                              MaterialPageRoute(builder: (context) => ProfilePage(user.id)));
                    },
                    child: ListTile(
                      leading: const Icon(
                        Icons.search,
                        color: Colors.black,
                      ),
                      trailing: CircleAvatar(
                        backgroundColor: Colors.white,
                        backgroundImage: (type == "hashtag")
                            ? null
                            : NetworkImage((user.data() as dynamic)['profilePic']),
                      ),
                      title: Text(
                        (type == "hashtag")
                            ? (user.data() as dynamic)['hashtag']
                            : (user.data() as dynamic)['userName'],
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
