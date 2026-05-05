import '../../common_functions/common_imports.dart';

// All OK Nripendra
class FansPage extends StatefulWidget {
  const FansPage({Key? key}) : super(key: key);

  @override
  _FansPageState createState() => _FansPageState();
}

class _FansPageState extends State<FansPage> {
  followuser(bool isFollowing, String targetUserId, String targetUserName,
      String targetUserProfilePic, String targetUserUserName) async {
    var onlineuser = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot followerUser = await usercollection.doc(onlineuser).get();
    if (!isFollowing) {
      usercollection.doc(targetUserId).collection(NMParameters.followers).doc(onlineuser).set({
        NMParameters.following: true,
        NMParameters.userId: onlineuser,
        NMParameters.profilePic: (followerUser.data() as dynamic)[NMParameters.profilePic],
        NMParameters.name: ((followerUser.data() as dynamic)[NMParameters.name] == null)
            ? ""
            : (followerUser.data() as dynamic)[NMParameters.name],
        NMParameters.userName: (followerUser.data() as dynamic)[NMParameters.userName]
      });
      usercollection.doc(onlineuser).collection('following').doc(targetUserId).set({
        NMParameters.userId: targetUserId,
        NMParameters.profilePic: targetUserProfilePic,
        NMParameters.name: targetUserName,
        NMParameters.userName: targetUserUserName
      });
    } else {
      usercollection.doc(targetUserId).collection(NMParameters.followers).doc(onlineuser).delete();
      usercollection.doc(onlineuser).collection(NMParameters.following).doc(targetUserId).delete();
    }
    setState(() {});
  }

  getFollowingStatus(String id) async {
    DocumentSnapshot data = await usercollection
        .doc(id)
        .collection(NMParameters.followers)
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .get();
    if (data.exists) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          NNavigationTitleStrings.fans,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: MyFonts.size20,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        elevation: 0.0,
      ),
      body: StreamBuilder(
        stream: usercollection
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .collection(NMParameters.followers)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return ListView.builder(
            itemCount: (snapshot.data as dynamic).docs.length,
            itemBuilder: (context, index) {
              DocumentSnapshot uds = (snapshot.data as dynamic).docs[index];
              return Container(
                padding: const EdgeInsets.all(5.0),
                margin: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage(uds[NMParameters.profilePic]),
                      radius: 20,
                    ),
                    Column(
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          uds[NMParameters.userName],
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          uds[NMParameters.name],
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    FutureBuilder(
                        future: getFollowingStatus(uds.id),
                        builder: (context, snapshot) {
                          return InkWell(
                            onTap: () {
                              followuser(
                                false,
                                uds.id,
                                uds[NMParameters.name],
                                uds[NMParameters.profilePic],
                                uds[NMParameters.userName],
                              );
                            },
                            borderRadius: BorderRadius.circular(5.0),
                            child: (snapshot.data == false)
                                ? Container(
                                    height: 30,
                                    width: 80,
                                    decoration: BoxDecoration(
                                      color: Colors.purple,
                                      borderRadius: BorderRadius.circular(5.0),
                                    ),
                                    child: Center(
                                      child: Text(
                                        NLabelStrings.follow,
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  )
                                : InkWell(
                                    onTap: () {
                                      followuser(
                                        true,
                                        uds.id,
                                        uds[NMParameters.name],
                                        uds[NMParameters.profilePic],
                                        uds[NMParameters.userName],
                                      );
                                    },
                                    borderRadius: BorderRadius.circular(5.0),
                                    child: Container(
                                      height: 30,
                                      width: 80,
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.purple),
                                        borderRadius: BorderRadius.circular(5.0),
                                      ),
                                      child: Center(
                                        child: Text(
                                          NLabelStrings.following,
                                          style: GoogleFonts.poppins(
                                            color: Colors.purple,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                          );
                        }),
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
