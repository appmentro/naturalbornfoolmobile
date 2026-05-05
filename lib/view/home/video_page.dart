import '../../widget/profile/profile_rotating_widget.dart';
import '../../widget/profile/profile_widget.dart';
import 'comments_page.dart';
import '../../common_functions/common_imports.dart';
import 'package:flutter/cupertino.dart';

class VideoPage extends StatefulWidget {
  const VideoPage({Key? key}) : super(key: key);

  @override
  _VideoPageState createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  late Stream mystream;
  late Stream adStream;
  late String uid;
  int count = 0;

  @override
  initState() {
    super.initState();
    uid = FirebaseAuth.instance.currentUser?.uid ?? "";
    mystream = videoscollection.snapshots();
    adStream = programmaticVideos.snapshots();
  }

  void updateData(String id, status) async {
    DocumentSnapshot snapshot = await videoscollection.doc(id).get();
    videoscollection.doc(id).update({'isFlagged': status});
  }

  likevideo(String id) async {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot doc = await videoscollection.doc(id).get();
    if ((doc.data() as dynamic)[NMParameters.likes].contains(uid)) {
      videoscollection.doc(id).update({
        NMParameters.likes: FieldValue.arrayRemove([uid]),
      });
    } else {
      videoscollection.doc(id).update({
        NMParameters.likes: FieldValue.arrayUnion([uid]),
      });
    }
  }

  void sharevideo(String video, String id) async {
    Share.share(video);
    DocumentSnapshot doc = await videoscollection.doc(id).get();
    videoscollection.doc(id).update({
      NMParameters.sharecount: (doc.data() as dynamic)[NMParameters.sharecount] + 1,
    });
  }

  @override
  Widget build(BuildContext context) {
    var adindex = 0;
    var curIndex = adindex;
    return Scaffold(
      body: StreamBuilder(
  stream: mystream,
  builder: (context, snapshot) {
    // ✅ FIRST: handle loading & null safely
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }

    if (!snapshot.hasData || snapshot.data == null) {
      return const Center(
        child: Text(
          "No videos in your list",
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
      );
    }

    // ✅ SAFE cast after checks
    final docs = (snapshot.data as dynamic).docs;

    if (docs == null || docs.isEmpty) {
      return const Center(
        child: Text(
          "No videos in your list",
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
      );
    }

    // ✅ SAFE debug prints
    print("------docs.length-----${docs.length}");

    // ✅ YOUR EXISTING LOOP (UNCHANGED)
    for (var n = 0; n < docs.length; n++) {
      reportingcollection
          .where(
            NMParameters.reportedContentOwner,
            isEqualTo: (docs[n].data() as dynamic)[NMParameters.uid],
          )
          .where(NMParameters.reportedUser, isEqualTo: uid)
          .get()
          .then((checkSnapshot) {
            if (checkSnapshot.size > 0) {
              updateData(
                (docs[n].data() as dynamic)[NMParameters.id],
                true,
              );
            } else {
              updateData(
                (docs[n].data() as dynamic)[NMParameters.id],
                false,
              );
            }
          });
    }

    // ✅ PAGE VIEW (UNCHANGED)
    return PageView.builder(
      itemCount: docs.length,
      controller: PageController(initialPage: 0, viewportFraction: 1),
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        DocumentSnapshot videos = docs[index];

        if (count > 0) {
          return StreamBuilder(
            stream: adStream,
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data == null) {
                return const Center(child: CircularProgressIndicator());
              }

              final adDocs = (snapshot.data as dynamic).docs;

              if (adDocs == null || adDocs.isEmpty) {
                return const SizedBox();
              }

              return Stack(
                children: [
                  (adDocs[curIndex].data() as dynamic)[NMParameters.videoPath] != null &&
                          (adDocs[curIndex].data() as dynamic)[NMParameters.videoPath] != ''
                      ? VideoPlayerItem(
                          (adDocs[curIndex].data() as dynamic)[NMParameters.videoPath],
                          (adDocs[curIndex].data() as dynamic)[NMParameters.previewimage],
                        )
                      : const SizedBox(),
                ],
              );
            },
          );
        }

        // ✅ ELSE BLOCK (UNCHANGED)
        return Visibility(
          visible: (videos.data() as dynamic)['isFlagged'] ? false : true,
          child: Stack(
            children: [
              VideoPlayerItem(
                (videos.data() as dynamic)[NMParameters.videourl],
                (videos.data() as dynamic)[NMParameters.previewimage],
              ),
              // 🔁 REST OF YOUR UI IS UNCHANGED
              Column(
                        children: [
                          // top section
                          SizedBox(
                            height: 70,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 20.0, right: 20.0),
                              child: Row(
                                // crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.end,
                                // mainAxisSize: MainAxisSize.min,
                                children: [
                                  PopupMenuButton(
                                    icon: const Icon(Icons.more_vert_outlined, color: Colors.white),
                                    itemBuilder:
                                        (context) => [
                                          const PopupMenuItem<int>(
                                            value: 0,
                                            child: Text(
                                              "Report Content",
                                              style: TextStyle(color: Colors.black),
                                            ),
                                          ),
                                          const PopupMenuItem<int>(
                                            value: 1,
                                            child: Text(
                                              "Block User",
                                              style: TextStyle(color: Colors.black),
                                            ),
                                          ),
                                        ],
                                    onSelected:
                                        (item) => {
                                          if (item == 0)
                                            {
                                              //Flagging video
                                              videoscollection
                                                  .doc((videos.data() as dynamic)[NMParameters.id])
                                                  .update({'isFlagged': true}),
                                              NMALertMessaging.showSnackBarSuceesMessage(
                                                context,
                                                "You reported this content, our team will take action on this content!",
                                                5,
                                              ),

                                              // Get.snackbar(
                                              //   "Success!",
                                              //   "",
                                              //   snackPosition: SnackPosition.BOTTOM,
                                              //   backgroundColor: Colors.green,
                                              //   colorText: Colors.white,
                                              //   duration: const Duration(seconds: 5),
                                              // ),
                                              reportingcollection.add({
                                                "reportType": "Content",
                                                "reportedUser":
                                                    FirebaseAuth.instance.currentUser!.uid,
                                                "reportedContent":
                                                    (videos.data() as dynamic)[NMParameters.id],
                                                "reportedContentOwner":
                                                    (videos.data() as dynamic)[NMParameters.uid],
                                              }),
                                            }
                                          else if (item == 1)
                                            {
                                              videoscollection
                                                  .doc((videos.data() as dynamic)[NMParameters.id])
                                                  .update({'isFlagged': true}),
                                              Get.snackbar(
                                                "Success!",
                                                "You blocked this content creator.",
                                                snackPosition: SnackPosition.BOTTOM,
                                                backgroundColor: Colors.green,
                                                colorText: Colors.white,
                                                duration: const Duration(seconds: 5),
                                              ),
                                              reportingcollection.add({
                                                "reportType": "User",
                                                "reportedUser":
                                                    FirebaseAuth.instance.currentUser!.uid,
                                                // "reportedContent": (videos.data()
                                                //     as dynamic)['videourl'],
                                                "reportedContentOwner":
                                                    (videos.data() as dynamic)[NMParameters.uid],
                                              }),
                                            },
                                        },
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // middle section
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // down captions, author , song name
                                Expanded(
                                  child: Container(
                                    height: 100,
                                    // color: Colors.amber,
                                    padding: const EdgeInsets.only(left: 20),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [

                                        Row(
                                          children: [
                                            const Icon(
                                              CupertinoIcons.person,
                                              size: 15,
                                              color: Colors.white,
                                            ),
                                            SizedBox(
                                              width: MediaQuery.of(context).size.width * 0.60,
                                              child: Text(
                                                // ignore: prefer_interpolation_to_compose_strings
                                                " " +
                                                    (videos.data() as dynamic)[NMParameters
                                                        .comedianname],
                                                style: mystyle(15, Colors.white, FontWeight.bold),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        
                                        Text(
                                          (videos.data() as dynamic)[NMParameters.description] ??
                                              '',
                                          style: mystyle(15, Colors.white, FontWeight.bold),
                                          maxLines: 2,
                                        ),
                                        
                                      ],
                                    ),
                                  ),
                                ),

                                // right section
                                Container(
                                  // color: Colors.orange,
                                  // width: 80,
                                  margin: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height / 12,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      NProfileIcon(
                                        onPressed: () {
                                          Get.to(ProfilePage(uid));
                                        },
                                        url:
                                            ((videos.data() as dynamic)[NMParameters.uid] != null)
                                                ? (videos.data() as dynamic)[NMParameters.uid]
                                                : NMParameters.defalutUserProfilePic,
                                        uid: (videos.data() as dynamic)[NMParameters.uid],
                                      ),
                                      Column(
                                        children: [
                                          InkWell(
                                            onTap:
                                                () => likevideo(
                                                  (videos.data() as dynamic)[NMParameters.id],
                                                ),
                                            child: Icon(
                                              Icons.favorite,
                                              size: 40,
                                              color:
                                                  (videos.data() as dynamic)[NMParameters.likes]
                                                          .contains(uid)
                                                      ? Colors.red
                                                      : Colors.white,
                                            ),
                                          ),
                                          const SizedBox(height: 7),
                                          Text(
                                            (videos.data() as dynamic)[NMParameters.likes].length
                                                .toString(),
                                            style: mystyle(18, Colors.white),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          InkWell(
                                            onTap:
                                                () => Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder:
                                                        (context) => CommentsPage(
                                                          (videos.data() as dynamic)[NMParameters
                                                              .id],
                                                          (videos.data() as dynamic)[NMParameters
                                                              .uid],
                                                        ),
                                                  ),
                                                ),
                                            child: const Icon(
                                              Icons.comment,
                                              size: 40,
                                              color: Colors.white,
                                            ),
                                          ),
                                          const SizedBox(height: 7),
                                          Text(
                                            (videos.data() as dynamic)[NMParameters.commentcount]
                                                .toString(),
                                            style: mystyle(18, Colors.white),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          InkWell(
                                            onTap:
                                                () => sharevideo(
                                                  (videos.data() as dynamic)[NMParameters.videourl],
                                                  (videos.data() as dynamic)[NMParameters.id],
                                                ),
                                            child: const Icon(
                                              Icons.reply,
                                              size: 40,
                                              color: Colors.white,
                                            ),
                                          ),
                                          const SizedBox(height: 7),
                                          Text(
                                            (videos.data() as dynamic)[NMParameters.sharecount]
                                                .toString(),
                                            style: mystyle(18, Colors.white),
                                          ),
                                        ],
                                      ),
                                      CircleAnimation(
                                        NRotatingProfileIcon(
                                          url:
                                              ((videos.data() as dynamic)[NMParameters
                                                      .profilepic] ??
                                                  NMParameters.defalutUserProfilePic),
                                        ),
                                        widget,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
            ],
          ),
        );
      },
    );
  },
),
    );
  }
}
