import '../../common_functions/common_imports.dart';
import '../../firebase/Firebase_services_.dart';
import '../../theme/styles_manager.dart';
import 'chat_page.dart';

class ProfilePage extends StatefulWidget {
  final String uid;
  // ignore: use_key_in_widget_constructors
  const ProfilePage(this.uid);
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ScrollController _controller = ScrollController();
  final FirebaseService firebaseService = FirebaseService();
  late String username = '';
  late String onlineuser;
  late Future myvideos;
  late String name = "";
  late String description = '';
  late String email = '';
  late String profilepic = '';
  late String profileVideoThumbnail = '';
  late String profileVideoUrl, userId = '';
  int likes = 0;
  late int followers;
  late int following;
  late bool isFollowing = false;
  bool dataisthere = false;

  @override
  void initState() {
    super.initState();
    if (widget.uid != null) {
      getalldata();
    } else {
      Get.offAllNamed(Routes.home);
    }
    profileVideoThumbnail = "";
    profileVideoUrl = "";
  }

  void _scrollDown() {
    _controller.jumpTo(_controller.position.maxScrollExtent);
  }

  getalldata() async {
    // get videos as future
    myvideos =
        videoscollection.where(NMParameters.uid, isEqualTo: widget.uid).get();
    // get onlineuser
    onlineuser = FirebaseAuth.instance.currentUser!.uid;
    print("---onlineuser------${onlineuser}");
    print("---widget------${widget.uid}");
    // get userdata
    DocumentSnapshot userdoc = await usercollection.doc(widget.uid).get();
    if ((userdoc.data() as dynamic) != null) {
      username = (userdoc.data() as dynamic)[NMParameters.userName];
      userId = (userdoc.data() as dynamic)[NMParameters.userId];
      email = (userdoc.data() as dynamic)[NMParameters.email];
      profilepic =
          ((userdoc.data() as dynamic)[NMParameters.profilePic] == null)
              ? NMParameters.defalutUserProfilePic
              : (userdoc.data() as dynamic)[NMParameters.profilePic];
      name =
          ((userdoc.data() as dynamic)[NMParameters.name] == null)
              ? ""
              : (userdoc.data() as dynamic)[NMParameters.name];
      profileVideoUrl =
          ((userdoc.data() as dynamic)[NMParameters.profileVideoUrl] == null)
              ? ""
              : (userdoc.data() as dynamic)[NMParameters.profileVideoUrl];
      description =
          ((userdoc.data() as dynamic)[NMParameters.description] == null)
              ? ""
              : (userdoc.data() as dynamic)[NMParameters.description];
      profileVideoThumbnail =
          ((userdoc.data() as dynamic)[NMParameters.profileVideoThumbnai] ==
                  null)
              ? ""
              : (userdoc.data() as dynamic)[NMParameters.profileVideoThumbnai];
    }
    // get likes;
    var documents =
        await videoscollection
            .where(NMParameters.uid, isEqualTo: widget.uid)
            .get();
    likes = documents.docs.length;
    var followersdocuments =
        await usercollection
            .doc((widget.uid == onlineuser) ? onlineuser : widget.uid)
            .collection(NMParameters.followers)
            .get();
    var followingdocuments =
        await usercollection
            .doc((widget.uid == onlineuser) ? onlineuser : widget.uid)
            .collection(NMParameters.following)
            .get();
    followers = followersdocuments.docs.length;
    following = followingdocuments.docs.length;
    myvideos =
        videoscollection.where(NMParameters.uid, isEqualTo: widget.uid).get();
    // check if already follwing

    usercollection
        .doc(widget.uid)
        .collection(NMParameters.followers)
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .get()
        .then((document) {
          if (!document.exists) {
            setState(() {
              isFollowing = false;
            });
          } else {
            setState(() {
              isFollowing = true;
            });
          }
        });
    setState(() {
      dataisthere = true;
    });
  }

  Future reportUser(String email, String uid, String targetUid) async {
    reportingcollection.add({
      NMParameters.reportType: "User",
      NMParameters.reportedUser: uid,
      NMParameters.reportedContent: "",
      NMParameters.reportedContentOwner: targetUid,
    });
  }

  followuser() async {
    DocumentSnapshot followerUser = await firebaseService.getUserData(
      onlineuser,
    );
    final followerData = (followerUser.data() as Map<String, dynamic>?) ?? {};
    if (!isFollowing) {
      // Add the follower
      firebaseService
          .addFollower(widget.uid, NMParameters.followers, onlineuser, {
            NMParameters.following: true,
            NMParameters.userId: onlineuser,
            NMParameters.profilePic:
                followerData[NMParameters.profilePic] ??
                NMParameters.defalutUserProfilePic,
            NMParameters.name: followerData[NMParameters.name] ?? "",
            NMParameters.userName: followerData[NMParameters.userName] ?? "",
          });
      usercollection
          .doc(onlineuser)
          .collection(NMParameters.following)
          .doc(widget.uid)
          .set({
            NMParameters.userId: widget.uid,
            NMParameters.profilePic: profilepic,
            NMParameters.name: name,
            NMParameters.userName: username,
          });
      notificationCollection.doc().set({
        NMParameters.fromId: widget.uid,
        NMParameters.name: followerData[NMParameters.name] ?? "",
        NMParameters.profilePic:
            (followerData[NMParameters.profilePic] ??
                NMParameters.defalutUserProfilePic),
        NMParameters.message: "started following you",
        NMParameters.toId: widget.uid,
      });
      setState(() {
        isFollowing = true;
        followers++;
      });
    } else {
      usercollection
          .doc(widget.uid)
          .collection(NMParameters.followers)
          .doc(onlineuser)
          .delete();
      usercollection
          .doc(onlineuser)
          .collection(NMParameters.following)
          .doc(widget.uid)
          .delete();
      setState(() {
        isFollowing = false;
        if (followers > 0) {
          followers--;
        }
      });
    }
  }

  void handleClick(int item) {
    switch (item) {
      case 0:
        reportUser(email, onlineuser, widget.uid);
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ), //this right here
              child: SizedBox(
                height: 280,
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Reporting and Blocking User",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Column(
                        children: [
                          Text(
                            "Thank You for reporting the user, we'll take action by manually reviewing the account and block this account after reviewing",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width * 0.70,
                          decoration: BoxDecoration(
                            color: Colors.purple,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              "Okay",
                              style: getMediumStyle(
                                color: Colors.black,
                                fontSize: MyFonts.size16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ChatScreen(userId, username)),
        );
        break;
    }
  }

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Future<List<DocumentSnapshot>> _fetchVideos() async {
  //   QuerySnapshot querySnapshot =
  //       await _firestore.collection(NMParameters.videos).where('isComplete', isEqualTo: true).get();
  //   return querySnapshot.docs;
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.0,
        title: Text(
          name,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: MyFonts.size20,
          ),
        ),
        actions: [
          (onlineuser == widget.uid)
              ? IconButton(
                onPressed: () {
                  Get.toNamed(Routes.settings, parameters: {email: email});
                },
                icon: const Icon(Icons.settings),
              )
              : PopupMenuButton<int>(
                onSelected: (item) => handleClick(item),
                itemBuilder:
                    (context) => [
                      PopupMenuItem(
                        value: 0,
                        child: Text(
                          "Report & Block User",
                          style: GoogleFonts.poppins(),
                        ),
                      ),
                      PopupMenuItem(
                        value: 1,
                        child: Text(
                          NLabelStrings.message,
                          style: GoogleFonts.poppins(),
                        ),
                      ),
                    ],
              ),
        ],
        centerTitle: true,
        // automaticallyImplyLeading: (onlineuser == widget.uid) ? false : true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body:
          dataisthere == false
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                controller: _controller,
                physics: const ScrollPhysics(),
                child: Container(
                  margin: const EdgeInsets.only(top: 20),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () => {},
                        child: CircleAvatar(
                          radius: 64,
                          backgroundColor: Colors.white,
                          child: ClipOval(
                            child: Image.network(
                              profilepic,
                              width: 128,
                              height: 128,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.network(
                                  NMParameters.defalutUserProfilePic,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        username,
                        style: mystyle(22, Colors.black, FontWeight.w500),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          InkWell(
                            onTap: () {
                              if (onlineuser == widget.uid) {
                                Get.toNamed(Routes.following);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    following.toString(),
                                    style: mystyle(
                                      23,
                                      Colors.black,
                                      FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    NLabelStrings.following,
                                    style: mystyle(
                                      17,
                                      Colors.grey,
                                      FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (onlineuser == widget.uid) {
                                Get.toNamed(Routes.fans);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    followers.toString(),
                                    style: mystyle(
                                      23,
                                      Colors.black,
                                      FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    NLabelStrings.fans,
                                    style: mystyle(
                                      17,
                                      Colors.grey,
                                      FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              _scrollDown();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    likes.toString(),
                                    style: mystyle(
                                      23,
                                      Colors.black,
                                      FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "Posts",
                                    style: mystyle(
                                      17,
                                      Colors.grey,
                                      FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      const SizedBox(height: 20),
                      const SizedBox(height: 10),
                      onlineuser == widget.uid
                          ? InkWell(
                            onTap:
                                () => Get.toNamed(
                                  Routes.editProfile,
                                  parameters: {
                                    NMParameters.name: name,
                                    NMParameters.userName: username,
                                    NMParameters.description: description,
                                    NMParameters.profilePic: profilepic,
                                    NMParameters.profileVideoUrl:
                                        profileVideoUrl,
                                    NMParameters.profileVideoThumbnail:
                                        profileVideoThumbnail,
                                  },
                                ),
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.40,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.purple,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  NLabelStrings.editProfile,
                                  style: mystyle(
                                    18,
                                    Colors.white,
                                    FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          )
                          : InkWell(
                            onTap: () => followuser(),
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.40,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.purple,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  isFollowing == false
                                      ? NLabelStrings.follow
                                      : NLabelStrings.unfollow,
                                  style: mystyle(
                                    20,
                                    Colors.white,
                                    FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      const SizedBox(height: 20),
                      Center(
                        child: Text(
                          (description == "") ? "No Description" : description,
                          style: GoogleFonts.poppins(),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Icon(Icons.dashboard_outlined),
                      Container(
                        height: 2,
                        margin: const EdgeInsets.only(top: 5.0),
                        width: MediaQuery.of(context).size.width * 0.50,
                        decoration: const BoxDecoration(
                          color: Colors.purpleAccent,
                        ),
                      ),
                      const SizedBox(height: 20),
                      FutureBuilder(
                        future: myvideos,
                        builder: (BuildContext context, snapshot) {
                          // print((snapshot.data as dynamic).docs);
                          if (!snapshot.hasData) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: (snapshot.data as dynamic).docs.length,
                            padding: const EdgeInsets.all(5.0),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 1,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                ),
                            itemBuilder: (BuildContext context, int index) {
                              DocumentSnapshot video =
                                  (snapshot.data as dynamic).docs[index];
                              return InkWell(
                                onTap: () {
                                  Get.toNamed(
                                    Routes.singlevideo,
                                    parameters: {
                                      NMParameters.vid:
                                          (video.data() as dynamic)[NMParameters
                                              .id],
                                    },
                                  );
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20.0),
                                  child: Image(
                                    image: NetworkImage(
                                      (video.data() as dynamic)[NMParameters
                                          .previewimage],
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
    );
  }
}
